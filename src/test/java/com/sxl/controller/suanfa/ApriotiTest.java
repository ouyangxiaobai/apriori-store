package com.sxl.controller.suanfa;

import java.util.*;
import org.junit.Test;
import org.junit.After;
import static org.junit.Assert.*;

public class ApriotiTest {
    @After public void reset() {
        Aprioti.AllItemSet.clear();
        Aprioti.originalItem = new Itemset();
    }

    private Set<Long> run(String... rows) {
        reset();
        for (String row : rows) {
            Aprioti.originalItem.itemset.add(new TreeSet<String>(Arrays.asList(row.split(","))));
        }
        return new TreeSet<Long>(Aprioti.aprioriProcess());
    }

    @Test public void repeatedClicksCountOncePerCustomer() {
        assertEquals(new TreeSet<Long>(Arrays.asList(2L,3L)), run("1,1,1,2","2,3","3,4"));
    }

    @Test public void sameClickTotalDifferentCustomers() {
        assertEquals(new TreeSet<Long>(Arrays.asList(1L,2L,3L)), run("1,1,2","1,2,3","3,4"));
    }
}
