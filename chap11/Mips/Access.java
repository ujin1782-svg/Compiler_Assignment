package Mips;

/** 변수 하나가 "어디에" 저장되는지를 나타내는 추상 클래스 (교재의 Frame.Access) */
public abstract class Access {
    /** fp(프레임 포인터) 식을 받아서, 이 변수를 읽고 쓰는 Tree 식을 돌려준다. */
    public abstract Tree.Exp exp(Tree.Exp framePtr);
}
