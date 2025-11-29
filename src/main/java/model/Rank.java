package model;

public class Rank {
	private String maDoi;
	private String tenDoi;
	private int played;
	private int win;
	private int draw;
	private int loss;
	private int goalsFor;
	private int goalsAgainst;

	public Rank(String maDoi, String tenDoi) {
		this.maDoi = maDoi;
		this.tenDoi = tenDoi;
	}

	public int getPoints() {
		return win * 3 + draw;
	}

	public int getGoalDifference() {
		return goalsFor - goalsAgainst;
	}

	// getters/setters
	public String getMaDoi() {
		return maDoi;
	}

	public void setMaDoi(String maDoi) {
		this.maDoi = maDoi;
	}

	public String getTenDoi() {
		return tenDoi;
	}

	public void setTenDoi(String tenDoi) {
		this.tenDoi = tenDoi;
	}

	public int getPlayed() {
		return played;
	}

	public void setPlayed(int played) {
		this.played = played;
	}

	public int getWin() {
		return win;
	}

	public void setWin(int win) {
		this.win = win;
	}

	public int getDraw() {
		return draw;
	}

	public void setDraw(int draw) {
		this.draw = draw;
	}

	public int getLoss() {
		return loss;
	}

	public void setLoss(int loss) {
		this.loss = loss;
	}

	public int getGoalsFor() {
		return goalsFor;
	}

	public void setGoalsFor(int goalsFor) {
		this.goalsFor = goalsFor;
	}

	public int getGoalsAgainst() {
		return goalsAgainst;
	}

	public void setGoalsAgainst(int goalsAgainst) {
		this.goalsAgainst = goalsAgainst;
	}
}
