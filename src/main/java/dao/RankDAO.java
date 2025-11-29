package dao;

import java.util.*;

import model.Rank;
import model.Match;

public class RankDAO {

    public List<Rank> getRankingRandom() {
        HashMap<String, Rank> map = new HashMap<>();
        Random rd = new Random();

       
        TeamDAO tdao = new TeamDAO();
        tdao.getAll().forEach(t -> {
            Rank r = new Rank(t.getMaDoi(), t.getTenDoi());
            map.put(t.getMaDoi(), r);
        });

     
        MatchDAO mdao = new MatchDAO();
        List<Match> listMatch = mdao.getAll();

      
        for (Match m : listMatch) {

          
            int homeGoals = rd.nextInt(6);
            int awayGoals = rd.nextInt(6);

            Rank home = map.get(m.getDoiNha());
            Rank away = map.get(m.getDoiKhach());

          
            home.setPlayed(home.getPlayed() + 1);
            away.setPlayed(away.getPlayed() + 1);

         
            home.setGoalsFor(home.getGoalsFor() + homeGoals);
            home.setGoalsAgainst(home.getGoalsAgainst() + awayGoals);

            away.setGoalsFor(away.getGoalsFor() + awayGoals);
            away.setGoalsAgainst(away.getGoalsAgainst() + homeGoals);

        
            if (homeGoals > awayGoals) {
                home.setWin(home.getWin() + 1);
                away.setLoss(away.getLoss() + 1);
            } else if (homeGoals < awayGoals) {
                away.setWin(away.getWin() + 1);
                home.setLoss(home.getLoss() + 1);
            } else {
                home.setDraw(home.getDraw() + 1);
                away.setDraw(away.getDraw() + 1);
            }
        }

     
        List<Rank> ranks = new ArrayList<>(map.values());
        ranks.sort((a, b) -> {
       
            int p = b.getPoints() - a.getPoints();
            if (p != 0) return p;

         
            int gd = b.getGoalDifference() - a.getGoalDifference();
            if (gd != 0) return gd;

        
            return b.getGoalsFor() - a.getGoalsFor();
        });

        return ranks;
    }
}
