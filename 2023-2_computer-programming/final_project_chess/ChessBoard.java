import java.awt.*;
import java.awt.event.*;
import java.awt.image.BufferedImage;
import javax.swing.*;
import javax.swing.border.*;
//======================================================Don't modify below===============================================================//
enum PieceType {king, queen, bishop, knight, rook, pawn, none}
enum PlayerColor {black, white, none}
public class ChessBoard {
    private final JPanel gui = new JPanel(new BorderLayout(3, 3));
    private JPanel chessBoard;
    private JButton[][] chessBoardSquares = new JButton[8][8];
    private Piece[][] chessBoardStatus = new Piece[8][8];
    private ImageIcon[] pieceImage_b = new ImageIcon[7];
    private ImageIcon[] pieceImage_w = new ImageIcon[7];
    private JLabel message = new JLabel("Enter Reset to Start");

    ChessBoard(){
        initPieceImages();
        initBoardStatus();
        initializeGui();
    }

    public final void initBoardStatus(){
        for(int i=0;i<8;i++){
            for(int j=0;j<8;j++) chessBoardStatus[j][i] = new Piece();
        }
    }

    public final void initPieceImages(){
        pieceImage_b[0] = new ImageIcon(new ImageIcon("./img/king_b.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_b[1] = new ImageIcon(new ImageIcon("./img/queen_b.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_b[2] = new ImageIcon(new ImageIcon("./img/bishop_b.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_b[3] = new ImageIcon(new ImageIcon("./img/knight_b.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_b[4] = new ImageIcon(new ImageIcon("./img/rook_b.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_b[5] = new ImageIcon(new ImageIcon("./img/pawn_b.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_b[6] = new ImageIcon(new BufferedImage(64, 64, BufferedImage.TYPE_INT_ARGB));

        pieceImage_w[0] = new ImageIcon(new ImageIcon("./img/king_w.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_w[1] = new ImageIcon(new ImageIcon("./img/queen_w.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_w[2] = new ImageIcon(new ImageIcon("./img/bishop_w.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_w[3] = new ImageIcon(new ImageIcon("./img/knight_w.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_w[4] = new ImageIcon(new ImageIcon("./img/rook_w.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_w[5] = new ImageIcon(new ImageIcon("./img/pawn_w.png").getImage().getScaledInstance(64, 64, java.awt.Image.SCALE_SMOOTH));
        pieceImage_w[6] = new ImageIcon(new BufferedImage(64, 64, BufferedImage.TYPE_INT_ARGB));
    }

    public ImageIcon getImageIcon(Piece piece){
        if(piece.color.equals(PlayerColor.black)){
            if(piece.type.equals(PieceType.king)) return pieceImage_b[0];
            else if(piece.type.equals(PieceType.queen)) return pieceImage_b[1];
            else if(piece.type.equals(PieceType.bishop)) return pieceImage_b[2];
            else if(piece.type.equals(PieceType.knight)) return pieceImage_b[3];
            else if(piece.type.equals(PieceType.rook)) return pieceImage_b[4];
            else if(piece.type.equals(PieceType.pawn)) return pieceImage_b[5];
            else return pieceImage_b[6];
        }
        else if(piece.color.equals(PlayerColor.white)){
            if(piece.type.equals(PieceType.king)) return pieceImage_w[0];
            else if(piece.type.equals(PieceType.queen)) return pieceImage_w[1];
            else if(piece.type.equals(PieceType.bishop)) return pieceImage_w[2];
            else if(piece.type.equals(PieceType.knight)) return pieceImage_w[3];
            else if(piece.type.equals(PieceType.rook)) return pieceImage_w[4];
            else if(piece.type.equals(PieceType.pawn)) return pieceImage_w[5];
            else return pieceImage_w[6];
        }
        else return pieceImage_w[6];
    }

    public final void initializeGui(){
        gui.setBorder(new EmptyBorder(5, 5, 5, 5));
        JToolBar tools = new JToolBar();
        tools.setFloatable(false);
        gui.add(tools, BorderLayout.PAGE_START);
        JButton startButton = new JButton("Reset");
        startButton.addActionListener(new ActionListener(){
            public void actionPerformed(ActionEvent e){
                initiateBoard();
            }
        });

        tools.add(startButton);
        tools.addSeparator();
        tools.add(message);

        chessBoard = new JPanel(new GridLayout(0, 8));
        chessBoard.setBorder(new LineBorder(Color.BLACK));
        gui.add(chessBoard);
        ImageIcon defaultIcon = new ImageIcon(new BufferedImage(64, 64, BufferedImage.TYPE_INT_ARGB));
        Insets buttonMargin = new Insets(0,0,0,0);
        for(int i=0; i<chessBoardSquares.length; i++) {
            for (int j = 0; j < chessBoardSquares[i].length; j++) {
                JButton b = new JButton();
                b.addActionListener(new ButtonListener(i, j));
                b.setMargin(buttonMargin);
                b.setIcon(defaultIcon);
                if((j % 2 == 1 && i % 2 == 1)|| (j % 2 == 0 && i % 2 == 0)) b.setBackground(Color.WHITE);
                else b.setBackground(Color.gray);
                b.setOpaque(true);
                b.setBorderPainted(false);
                chessBoardSquares[j][i] = b;
            }
        }

        for (int i=0; i < 8; i++) {
            for (int j=0; j < 8; j++) chessBoard.add(chessBoardSquares[j][i]);

        }
    }

    public final JComponent getGui() {
        return gui;
    }

    public static void main(String[] args) {
        Runnable r = new Runnable() {
            @Override
            public void run() {
                ChessBoard cb = new ChessBoard();
                JFrame f = new JFrame("Chess");
                f.add(cb.getGui());
                f.setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
                f.setLocationByPlatform(true);
                f.setResizable(false);
                f.pack();
                f.setMinimumSize(f.getSize());
                f.setVisible(true);
            }
        };
        SwingUtilities.invokeLater(r);
    }

    //================================Utilize these functions========================================//

    class Piece{
        PlayerColor color;
        PieceType type;

        Piece(){
            color = PlayerColor.none;
            type = PieceType.none;
        }
        Piece(PlayerColor color, PieceType type){
            this.color = color;
            this.type = type;
        }
    }

    public void setIcon(int x, int y, Piece piece){
        chessBoardSquares[y][x].setIcon(getImageIcon(piece));
        chessBoardStatus[y][x] = piece;
    }

    public Piece getIcon(int x, int y){
        return chessBoardStatus[y][x];
    }

    public void markPosition(int x, int y){
        chessBoardSquares[y][x].setBackground(Color.pink);
    }

    public void unmarkPosition(int x, int y){
        if((y % 2 == 1 && x % 2 == 1)|| (y % 2 == 0 && x % 2 == 0)) chessBoardSquares[y][x].setBackground(Color.WHITE);
        else chessBoardSquares[y][x].setBackground(Color.gray);
    }

    public void setStatus(String inpt){
        message.setText(inpt);
    }

    public void initiateBoard(){
        for(int i=0;i<8;i++){
            for(int j=0;j<8;j++) setIcon(i, j, new Piece());
        }
        setIcon(0, 0, new Piece(PlayerColor.black, PieceType.rook));
        setIcon(0, 1, new Piece(PlayerColor.black, PieceType.knight));
        setIcon(0, 2, new Piece(PlayerColor.black, PieceType.bishop));
        setIcon(0, 3, new Piece(PlayerColor.black, PieceType.queen));
        setIcon(0, 4, new Piece(PlayerColor.black, PieceType.king));
        setIcon(0, 5, new Piece(PlayerColor.black, PieceType.bishop));
        setIcon(0, 6, new Piece(PlayerColor.black, PieceType.knight));
        setIcon(0, 7, new Piece(PlayerColor.black, PieceType.rook));
        for(int i=0;i<8;i++){
            setIcon(1, i, new Piece(PlayerColor.black, PieceType.pawn));
            setIcon(6, i, new Piece(PlayerColor.white, PieceType.pawn));
        }
        setIcon(7, 0, new Piece(PlayerColor.white, PieceType.rook));
        setIcon(7, 1, new Piece(PlayerColor.white, PieceType.knight));
        setIcon(7, 2, new Piece(PlayerColor.white, PieceType.bishop));
        setIcon(7, 3, new Piece(PlayerColor.white, PieceType.queen));
        setIcon(7, 4, new Piece(PlayerColor.white, PieceType.king));
        setIcon(7, 5, new Piece(PlayerColor.white, PieceType.bishop));
        setIcon(7, 6, new Piece(PlayerColor.white, PieceType.knight));
        setIcon(7, 7, new Piece(PlayerColor.white, PieceType.rook));
        for(int i=0;i<8;i++){
            for(int j=0;j<8;j++) unmarkPosition(i, j);
        }
        onInitiateBoard();
    }
//======================================================Don't modify above==============================================================//



    //======================================================Implement below=================================================================//
    enum MagicType {MARK, CHECK, CHECKMATE};
    private int selX = -1, selY = -1;
    private boolean check, checkmate, end;
    private PlayerColor currentPlayer;
    private boolean afterMove;


    class ButtonListener implements ActionListener {
        int x;
        int y;

        ButtonListener(int x, int y) {
            this.x = x;
            this.y = y;
        }

        public void actionPerformed(ActionEvent e) {
            if (!end) {
                if (chessBoardStatus[y][x].color != PlayerColor.none && chessBoardStatus[y][x].color == currentPlayer) {
                    // If a piece of the current player is clicked, unmark the position of the previously selected piece
                    if (selX != -1 && selY != -1) {
                        unmarkPosition(selX, selY);
                    }

                    markPosition(x, y);

                    selX = x;
                    selY = y;

                    highlightValidMoves(selX, selY);
                } else if (selX != -1 && selY != -1) {
                    movePiece(selX, selY, x, y);
                }
            }
        }

        private void highlightValidMoves(int startX, int startY) {
            clearMarkings();

            for (int i = 0; i < 8; i++) {
                for (int j = 0; j < 8; j++) {
                    if (isValidMove(startX, startY, i, j)) {
                        markPosition(i, j);
                    }
                }
            }
        }

    }


    private void clearMarkings() {
        for (int i = 0; i < 8; i++) {
            for (int j = 0; j < 8; j++) {
                unmarkPosition(i, j);
            }
        }
    }
    private void movePiece(int startX, int startY, int endX, int endY) {
        Piece selectedPiece = getIcon(startX, startY);

        if (isValidMove(startX, startY, endX, endY)) {
            setIcon(endX, endY, selectedPiece);
            setIcon(startX, startY, new Piece());

            if (selectedPiece.type == PieceType.pawn
                    && ((selectedPiece.color == PlayerColor.white && endX == 0) || (selectedPiece.color == PlayerColor.black && endX == 7))) {
                setIcon(endX, endY, new Piece(selectedPiece.color, PieceType.queen));
            }

            unmarkPosition(startX, startY);

            afterMove = true;
            onInitiateBoard();

            selX = -1;
            selY = -1;

            clearMarkings();
        } else {
            setStatus("Invalid move");
        }
    }
    private boolean isValidMove(int startX, int startY, int endX, int endY) {
        if (startX < 0 || startX >= 8 || startY < 0 || startY >= 8) {
            return false;
        }
        if (getIcon(startX, startY).color != currentPlayer) {
            return false;
        }
        return isLegalMove(startX, startY, endX, endY);
    }

    private boolean isLegalMove(int startX, int startY, int endX, int endY) {
        if (startX < 0 || startX >= 8 || startY < 0 || startY >= 8 || endX < 0 || endX >= 8 || endY < 0 || endY >= 8) {
            return false;
        }
        Piece selectedPiece = getIcon(startX, startY);
        Piece destinationPiece = getIcon(endX, endY);

        if (selectedPiece.color == PlayerColor.none) {
            return false;
        }
        if (startX == endX && startY == endY) {
            return false;
        }
        if (destinationPiece.color == selectedPiece.color) {
            return false;
        }
        if (!isValidPieceMove(selectedPiece, startX, startY, endX, endY)) {
            return false;
        }
        return !leavesKingInCheck(startX, startY, endX, endY);
    }

    private boolean isValidPieceMove(Piece selectedPiece, int startX, int startY, int endX, int endY) {
        switch (selectedPiece.type) {
            case king:
                return Math.abs(endX - startX) <= 1 && Math.abs(endY - startY) <= 1;

            case queen:
                return isValidRookMove(startX, startY, endX, endY) || isValidBishopMove(startX, startY, endX, endY);

            case rook:
                return isValidRookMove(startX, startY, endX, endY) && !piecesInPath(startX, startY, endX, endY);

            case bishop:
                return isValidBishopMove(startX, startY, endX, endY) && !piecesInPath(startX, startY, endX, endY);

            case knight:
                int dx = Math.abs(endX - startX);
                int dy = Math.abs(endY - startY);
                return (dx == 2 && dy == 1) || (dx == 1 && dy == 2);

            case pawn:
                return isValidPawnMove(selectedPiece, startX, startY, endX, endY);
            default:
                return false;
        }
    }

    // Whether the piece at (startX, startY) attacks the square (endX, endY); pawns attack diagonally only
    private boolean isAttacking(int startX, int startY, int endX, int endY) {
        Piece attacker = getIcon(startX, startY);
        if (attacker.color == PlayerColor.none || (startX == endX && startY == endY)) {
            return false;
        }
        if (attacker.type == PieceType.pawn) {
            int forward = (attacker.color == PlayerColor.white) ? -1 : 1;
            return endX - startX == forward && Math.abs(endY - startY) == 1;
        }
        return isValidPieceMove(attacker, startX, startY, endX, endY);
    }

    private boolean isKingAttacked(PlayerColor color) {
        int kingX = -1, kingY = -1;
        for (int i = 0; i < 8; i++) {
            for (int j = 0; j < 8; j++) {
                if (chessBoardStatus[i][j].color == color && chessBoardStatus[i][j].type == PieceType.king) {
                    kingX = j;
                    kingY = i;
                }
            }
        }
        if (kingX == -1) {
            return false;
        }

        for (int i = 0; i < 8; i++) {
            for (int j = 0; j < 8; j++) {
                if (chessBoardStatus[i][j].color != color && chessBoardStatus[i][j].color != PlayerColor.none && isAttacking(j, i, kingX, kingY)) {
                    return true;
                }
            }
        }
        return false;
    }

    private boolean leavesKingInCheck(int startX, int startY, int endX, int endY) {
        Piece mover = chessBoardStatus[startY][startX];
        Piece captured = chessBoardStatus[endY][endX];

        chessBoardStatus[endY][endX] = mover;
        chessBoardStatus[startY][startX] = new Piece();
        boolean attacked = isKingAttacked(mover.color);
        chessBoardStatus[startY][startX] = mover;
        chessBoardStatus[endY][endX] = captured;
        return attacked;
    }

    private boolean hasLegalMove(PlayerColor color) {
        for (int i = 0; i < 8; i++) {
            for (int j = 0; j < 8; j++) {
                if (chessBoardStatus[j][i].color != color) {
                    continue;
                }
                for (int m = 0; m < 8; m++) {
                    for (int n = 0; n < 8; n++) {
                        if (isLegalMove(i, j, m, n)) {
                            return true;
                        }
                    }
                }
            }
        }
        return false;
    }

    private String colorName(PlayerColor color) {
        return (color == PlayerColor.white) ? "White" : "Black";
    }


    private boolean piecesInPath(int startX, int startY, int endX, int endY) {
        int dx = (endX > startX) ? 1 : ((endX < startX) ? -1 : 0);
        int dy = (endY > startY) ? 1 : ((endY < startY) ? -1 : 0);
        int x = startX + dx;
        int y = startY + dy;


        while ((x != endX || y != endY) && x >= 0 && x < 8 && y >= 0 && y < 8) {
            if (getIcon(x, y).color != PlayerColor.none ) {
                return true;
            }
            x += dx;
            y += dy;
        }
        return false;
    }
    private boolean isValidPawnMove(Piece selectedPiece, int startX, int startY, int endX, int endY) {
        if (selectedPiece.color == PlayerColor.white) {
            if (startX == 6) {
                if (endX - startX >= -2 && endX - startX <= 0 && Math.abs(endY - startY) == 0 && chessBoardStatus[endY][endX].color != PlayerColor.black
                        && (endX - startX != -2 || chessBoardStatus[startY][startX - 1].color == PlayerColor.none)) {
                    return true;
                }
            } else {
                if (endX - startX == -1 && Math.abs(endY - startY) == 0 && chessBoardStatus[endY][endX].color != PlayerColor.black) {
                    return true;
                }
            }
            if (endX - startX == -1 && Math.abs(endY - startY) == 1 && chessBoardStatus[endY][endX].color == PlayerColor.black) {
                return true;
            }
        } else if (selectedPiece.color == PlayerColor.black) {
            if (startX == 1) {
                if (endX - startX <= 2 && endX - startX >= 0 && Math.abs(endY - startY) == 0 && chessBoardStatus[endY][endX].color != PlayerColor.white
                        && (endX - startX != 2 || chessBoardStatus[startY][startX + 1].color == PlayerColor.none)) {
                    return true;
                }
            } else {
                if (endX - startX == 1 && Math.abs(endY - startY) == 0 && chessBoardStatus[endY][endX].color != PlayerColor.white) {
                    return true;
                }
            }
            if (endX - startX == 1 && Math.abs(endY - startY) == 1 && chessBoardStatus[endY][endX].color == PlayerColor.white) {
                return true;
            }
        }
        return false;
    }


    private boolean isValidRookMove(int startX, int startY, int endX, int endY) {
        return (startX == endX || startY == endY) && !piecesInPath(startX, startY, endX, endY);
    }

    private boolean isValidBishopMove(int startX, int startY, int endX, int endY) {
        return Math.abs(endX - startX) == Math.abs(endY - startY) && !piecesInPath(startX, startY, endX, endY);
    }

    private void switchPlayer() {
        currentPlayer = (currentPlayer == PlayerColor.black) ? PlayerColor.white : PlayerColor.black;
    }
    private boolean isKingPresent(PlayerColor color) {
        for (int i = 0; i < 8; i++) {
            for (int j = 0; j < 8; j++) {
                if (chessBoardStatus[i][j].color == color && chessBoardStatus[i][j].type == PieceType.king) {
                    return true; // King is present
                }
            }
        }
        return false;
    }
    private boolean isCheck(PlayerColor player) {
        return isKingAttacked(player == PlayerColor.white ? PlayerColor.black : PlayerColor.white);
    }
    private void onInitiateBoard() {
        end = false;
        if (!afterMove) {
            currentPlayer = PlayerColor.black;
            selX = -1;
            selY = -1;
        }
        afterMove = false;
        if (!isKingPresent(PlayerColor.black)) {
            setStatus("Game Over! White wins!");
            currentPlayer = PlayerColor.white;
            end = true;
            return;
        } else if (!isKingPresent(PlayerColor.white)) {
            setStatus("Game Over! Black wins!");
            currentPlayer = PlayerColor.white;
            end = true;
            return;
        }

        check = isCheck(currentPlayer);
        PlayerColor opponent = (currentPlayer == PlayerColor.white) ? PlayerColor.black : PlayerColor.white;
        boolean canMove = hasLegalMove(opponent);
        checkmate = false;

        if (check && !canMove) {
            checkmate = true;
            setStatus("Checkmate! " + colorName(currentPlayer) + " wins!");
            end = true;
        } else if (!check && !canMove) {
            setStatus("Stalemate! Draw.");
            end = true;
        } else if (check) {
            switchPlayer();
            setStatus(currentPlayer + "'s turn, Check");
        } else {
            switchPlayer();
            setStatus(currentPlayer + "'s turn");
        }
    }
}
