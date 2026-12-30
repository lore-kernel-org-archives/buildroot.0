Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC477606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XhMULmMN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB3CE80AE7;
	Wed, 30 Dec 2026 21:57:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hsESgX7jEjc9; Wed, 30 Dec 2026 21:57:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 577B280B89
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667852;
	b=FQuIABYQaVuIM6mPTyP9a2xx31y49GaUX/6/kMKJqO9o3kZd6sjzwsn3CCZ3Ii2B9CaX
	 UBDUKGIBcbpixjsh7bhHkXxhzgKyrBxStAZb205i3Gm+vzBWIhU69ku/Msggg64IC1S14
	 xpiiZpAl0i7dkb/rA+spRSlNQ7zr7lPoe5cJmvzOOspTsfW3qdEV5E1iPE8894YBCd6Z0
	 EO7PBZTRIMLIapAsyBVQLuSOGzqzsnynGdtVRV2akyFY/4doWKnkRVzfi3uLGd6jYzPdk
	 ThG/3DuV+ts734IDFqcD1YIsvD0W5oHe0Cy0hiJ82pkiClnR6FKa+hnB8jVc8g8YBjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667852;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-DetectorID-Processed:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=vj1RtwSwlYiPW7m53BfeXG3alTJpq1aTZgiju1CfpTM=;
	b=BCnZYzPg2PPUxXktmDBfvteTtCJfANO2ZVTcvWKT/w3M11LNxZr8ec39cwtajzW2BiaL
	 jwGrEdoKvK5oJWW0xCbkly7KFenk7qUqzDWTEET+XRuy/249DlKcs8c6LiVUmD1SQpXiW
	 JYaSTFnIzJK+VcdddF9y7M41qi+SwabbvqSToxfthwKDb85mI8E+wma3UEr/YYnPf86WA
	 xu2g2y6HsWajXz/BMYsPGstWOSmMlh984BxuisdaR0OOIU20/pUNPE5u6F+MMhzAIAvfH
	 bwDepj82kbsuTGFBQKfNiGAtCbhJYp82jx9JbNEe1PmACxs9xrfUd+AFJKwQk85vOQw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667852;
	bh=vj1RtwSwlYiPW7m53BfeXG3alTJpq1aTZgiju1CfpTM=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=XhMULmMNyZX86D+GefEw2QSv/+ywpIAIRLeVVGB+Eq9Ha+iyEKjBHSWUjYVupJi4r
	 fDtMQGtx0T05ukHK3AABmEQ9WanT3t5FiAGZJ57+HCbG7beH5ReIF4bQBAGCKV3z8l
	 YQDG0C5P27YdnxG0Gg5BN7yUsQ9HP2+1ehx+D7CHVyiAsDmwqQd+38rPV+JUsLBGKJ
	 POBGJDSOCNcjmFuql0F+90OiQd8fMK+Vo9yw5L0iIAPaxn7fZsS9FbDnYF5eW1qVEV
	 zbU3xTnKB98bODa0yjiHPEzNx4xVToNa45/OQPy3LCbu44f4r8UXA8YZJsZdYivDv+
	 buy/fGLTCZARA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 577B280B89;
	Wed, 30 Dec 2026 21:57:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 77BA43D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 753E460702
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EPnKp1gR3aiz for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:57:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8B802606BD
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a61; helo=mail-vk1-xa61.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-vk1-xa61.google.com (mail-vk1-xa61.google.com
 [IPv6:2607:f8b0:4864:20::a61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8B802606BD
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:57:24 +0000 (UTC)
Received: by mail-vk1-xa61.google.com with SMTP id
 71dfb90a1353d-5f1c92fbfc8so3808525e0c.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667844; x=1799272644;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GAcGqTZgsKp+qUaN/OFXwFg7RFh9YU9AnS/VhUzKNFM=;
 b=w7TlPK5w6aQbEIZ+WR6BW9aCp7/VEg34Oxr5WOf2AjQ3YvimmWK0iPrkqdFdO27X4h
 eyS3dL84NZbtStuY7c3wX80cUBO7rEXCZBWZIXxVeEHDElK9TMugAOjbi25Ff8McwV0n
 OA0TzE7UytBae9/1SNF5Jy3b+nked4WUrU9wHmYP0lkRNWpE3zMJ97y/slZ13q1czuiL
 n4a/Kpdm2SlujXQFB1s3xnp/CS0snat7oYoZCt4LDRnl9qiIhu1qgQTsHsvfC3E4W6+y
 e098t51903yNUO+k77jr7U83pST4zVE8CVaMupEoWE6MHsTQKNAN/DXoOGWJq80i8K9S
 vTUQ==
X-Gm-Message-State: AB4q+uEk5+mM94w9RB/j/vZajZ5o9fu7yKBn2LmU3+DLvx9Hmoo7c1Qv
 a3o37mB2D0IRwGyfVwH1L9pUwQS9NgIBAbEeB0qFW1hczltG5ME9GTpkdFQ4aSZNWkgxaTRL80x
 2yjz0YCqE/oqRnVF1Ou5cm2HnwMjanZl00Q+9OsEagDMYPeYHBKTw8RwVEqCuYoNo8RVrzyqDUH
 6vtj/asd3M4vBd5KftIDqOkmbk2KX9LYpFWbAQRKKO2UzAfxJGLRDWVt8k+BNAgJaSFXJCu2Dk9
 LsCfjQZkgkQgn6b3A==
X-Gm-Gg: AZFdTZf1NVjMPNN1UqjgojtOiFTaMXqslen8U7wfbkJSnfxkL2GOy9QzqKM2DBpyc69
 qNUh6cVcwZSu1COnktTXT98X2G9oAVG8u0hnoW0c9Dlorg5EqosChIOuupy0qyBfZlrFg5JA1fn
 73BCR6dqsySxzs/YX7e/eSTyJ9xFU1FBBPeQy7NyNQKm457vQRqVbSLLGPRLjoU8TR+3xlYDX43
 Q8mXbAITfJBmOW4wtJJO6YFvIhcdS48eTHvKpQDPZhKlw3qMnp/q6uj0J09NfLFf847VI+xJjbO
 Nd9mPLwqVHGQE1iILXjK1iX8dk2cNgxE5LLqYXVcDdCROmkRtxRnslNsdRv2iYgycF/3kU/jSNm
 95ZpGAdFz5FJvP3cRRT7IBb46pAZ5/isMgP7HFegwuHRbC6odyLqgfkQzsX5ixC/Vf4HZ5stX1T
 Lw7yZ059F2p6NjRASb6atQK32RwwvmqOIIhgj8XYjwmVl7xNkf
X-Received: by 2002:a05:6122:84:b0:5ef:d4e8:a850 with SMTP id
 71dfb90a1353d-5f1f243f3ccmr3976320e0c.10.1798667843653; 
 Wed, 30 Dec 2026 13:57:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 71dfb90a1353d-5f1d8f41ba6sm972577e0c.1.2026.12.30.13.57.22
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:57:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3425098ae4bso10008370eec.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:57:22 -0800 (PST)
X-Received: by 2002:a05:701a:8142:10b0:1ba:87f8:19bb with SMTP id
 a92af1059eb24-1c9bb0c0c2fmr26511938c88.10.1798667841795; 
 Wed, 30 Dec 2026 13:57:21 -0800 (PST)
X-Received: by 2002:a05:701a:8142:10b0:1ba:87f8:19bb with SMTP id
 a92af1059eb24-1c9bb0c0c2fmr26511897c88.10.1798667841084; 
 Wed, 30 Dec 2026 13:57:21 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c153320c87sm106719195c88.0.2026.12.30.13.57.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:57:20 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:56:50 -0800
Message-ID: <20261230215713.2274237-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 02/25] package/pkg-hare: fix path to the
 Makefile with <pkg>_SUBDIR
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Florian Fainelli via buildroot <buildroot@buildroot.org>
Reply-To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Gary Bisson <bisson.gary@gmail.com>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Arnout Vandecappelle <arnout@rnout.be>, Petr Vorel <petr.vorel@gmail.com>,
 Spenser Gilliland <spenser@gillilanding.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Romain Naour <romain.naour@gmail.com>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The build commands look for an 'all' target in the Makefile of the
package, but the path to the Makefile is missing a slash:
$(<pkg>_SRCDIR)Makefile.

This works when <pkg>_SUBDIR is empty, because <pkg>_SRCDIR then ends
with a slash. However, with e.g. <pkg>_SUBDIR = src, this looks for
srcMakefile, which doesn't exist, so the default target is built instead
of 'all'. The other commands are not affected, because they use
<pkg>_SRCDIR as the argument of -C.

Add the missing slash. None of the Hare packages we have set
<pkg>_SUBDIR, so they are not affected.

Fixes: 44d38432343e ("package/pkg-hare.mk: new infrastructure")

Reported-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 package/pkg-hare.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/pkg-hare.mk b/package/pkg-hare.mk
index 94705e21458c..437279452fac 100644
--- a/package/pkg-hare.mk
+++ b/package/pkg-hare.mk
@@ -48,7 +48,7 @@ ifndef $(2)_BUILD_CMDS
 # https://harelang.org/documentation/usage/project-structure.html#makefiles
 # but in real world, the target "all" is not always the default one
 define $(2)_BUILD_CMDS
-	if grep "^all:" $$($(2)_SRCDIR)Makefile > /dev/null; then \
+	if grep "^all:" $$($(2)_SRCDIR)/Makefile > /dev/null; then \
 		target=all ; \
 	fi ; \
 	$(MAKE) -C $$($(2)_SRCDIR) HARE="$$(HARE_RUN_CMD)" HAREFLAGS="$$(HARE_ARCH_OPT) $$(HARE_LIBDIR_OPT)" $$$${target}
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
