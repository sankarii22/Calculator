import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

class Calc extends Frame implements ActionListener {
    TextField display;

    Button b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,plus,minus,multiply,divide,equals,clear;

    Calc() {
        display = new TextField("0");
        display.setBounds(50, 50, 200, 30);

        b0=new Button("0");
        b0.setBounds(50,400,80,80);
        b0.addActionListener(this);

        b1=new Button("1");
        b1.setBounds(50,300,80,80);
        b1.addActionListener(this);

        b2=new Button("2");
        b2.setBounds(150,300,80,80);
        b2.addActionListener(this);

        b3=new Button("3");
        b3.setBounds(250,300,80,80);
        b3.addActionListener(this);

        b4=new Button("4");
        b4.setBounds(50,200,80,80);
        b4.addActionListener(this);

        b5=new Button("5");
        b5.setBounds(150,200,80,80);
        b5.addActionListener(this);

        b6=new Button("6");
        b6.setBounds(250,200,80,80);
        b6.addActionListener(this);

        b7=new Button("7");
        b7.setBounds(50,100,80,80);
        b7.addActionListener(this);

        b8=new Button("8");
        b8.setBounds(150,100,80,80);
        b8.addActionListener(this);

        b9=new Button("9");
        b9.setBounds(250,100,80,80);
        b9.addActionListener(this);

        plus=new Button("+");
        plus.setBounds(350,300,80,80);
        plus.addActionListener(this);

        minus=new Button("-");
        minus.setBounds(350,200,80,80);
        minus.addActionListener(this);

        multiply=new Button("*");
        multiply.setBounds(350,100,80,80);
        multiply.addActionListener(this);

        divide=new Button("/");
        divide.setBounds(350,400,80,80);
        divide.addActionListener(this);

        equals=new Button("=");
        equals.setBounds(150,400,80,80);
        equals.addActionListener(this);

        clear=new Button("C");
        clear.setBounds(250,400,80,80);
        clear.addActionListener(this);

        add(display);
        add(b0);
        add(b1);
        add(b2);
        add(b3);
        add(b4);
        add(b5);
        add(b6);
        add(b7);
        add(b8);
        add(b9);
        add(plus);
        add(minus);
        add(multiply);
        add(divide);
        add(equals);
        add(clear);


        setSize(500, 800);
        setLayout(null);
        setTitle("Calculator");
        setVisible(true);
    }

    public void actionPerformed(ActionEvent e) {
        if(e.getSource()==b0){
            String exp=display.getText();
            exp+="0";
            display.setText(exp);
        }
        if(e.getSource()==b1){
            String exp=display.getText();
            exp+="1";
            display.setText(exp);
        }
        if(e.getSource()==b2){
            String exp=display.getText();
            exp+="2";
            display.setText(exp);
        }
        if(e.getSource()==b3){
            String exp=display.getText();
            exp+="3";
            display.setText(exp);
        }
        if(e.getSource()==b4){
            String exp=display.getText();
            exp+="4";
            display.setText(exp);
        }
        if(e.getSource()==b5){
            String exp=display.getText();
            exp+="5";
            display.setText(exp);
        }
        if(e.getSource()==b6){
            String exp=display.getText();
            exp+="6";
            display.setText(exp);
        }
        if(e.getSource()==b7){
            String exp=display.getText();
            exp+="7";
            display.setText(exp);
        }
        if(e.getSource()==b8){
            String exp=display.getText();
            exp+="8";
            display.setText(exp);
        }
        if(e.getSource()==b9){
            String exp=display.getText();
            exp+="9";
            display.setText(exp);
        }

        if(e.getSource()==plus){
            String exp=display.getText();
            exp+="+";
            display.setText(exp);
        }

        if(e.getSource()==minus){
            String exp=display.getText();
            exp+="-";
            display.setText(exp);
        }

        if(e.getSource()==multiply){
            String exp=display.getText();
            exp+="*";
            display.setText(exp);
        }

        if(e.getSource()==divide){
            String exp=display.getText();
            exp+="/";
            display.setText(exp);
        }

        if(e.getSource()==clear){
            display.setText("0");
        }

        if(e.getSource()==equals){
            int a,b,i;
            char op='+';

            String exp=display.getText();
            String tempA="", tempB="";
            for(i=0;i<exp.length();i++){
                if(Character.isDigit(exp.charAt(i))){
                    tempA+=exp.charAt(i);
                }
                else{
                    op=exp.charAt(i);
                    break;
                }
            }
            tempB=exp.substring(i+1);

            a=Integer.parseInt(tempA);
            b=Integer.parseInt(tempB);

            int res=0;
            switch(op){
                case '+':
                    res=a+b;
                    break;
                case '-':
                    res=a-b;
                    break;
                case '*':
                    res=a*b;
                    break;
                case '/':
                    res=a/b;
                    break;
            }
            display.setText(String.valueOf(res));
        }

    }
    public static void main(String[] args){
        new Calc();
    }
}
