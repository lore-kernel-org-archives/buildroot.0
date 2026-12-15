Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743DF606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 15:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j1vw3OCE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 364A360C16;
	Tue, 15 Dec 2026 15:58:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mMObSfbC_HLw; Tue, 15 Dec 2026 15:58:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0807560BAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797350295;
	b=du/+jV2JBKizcLbGwuwnA8LMn0+UaNL7h6EIytuhberqwRqEy/4UetxnShgE/oeJG3nw
	 HMutcV+WhUyDaw+LY5m3P4N9TbE0EjpWjTDJUJ/bg5sf5bzGyJC/aBf0hIuaKJml2qaBZ
	 lEjOXuI0VpnA2qqL9JEouvIkNyoaeIZg3HTgJH9iQcaVxIyy3QW3kUr+1RFoqAwEwiEjF
	 uyKdI/g65vwy91uikD6lBSXJ39ZvX3v+tB2syWhFQ6K06LppVg0FrJQQ3Tr95Pbsio+nu
	 nd91NhopyVas0BfkxcXLkQryQBi2zYVeYO2FlwL0y9qCXanLvbPyd6IIO3ogw5i/LHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350295;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=/8IDcb30qHzwo4Ya19v89ncSWNbJjmGtcu/apgvh5yg=;
	b=TuLLxIreCXDwn9H/Ut6p4rSaIwqA9zWsGtCAQWSWRAyFqIYZVqMn+m3u9HCYqR4dQJGB
	 ZKZHgJCCCMIwj6W7rpl8mPdIHSX9oqIm/1pnho8HmI5PcgWYo/iK89XYMJyiYnBGtBPVK
	 PBAUKkgCMUoTjW4w3nTA5G/fickhS5KpNMQZWHs8B+5DByhnwSCqUfmaLtc1Lhu0Z4y6a
	 Ihh7KesL+bXWVcc3ZF0zotDPTcfgiHx66J/Qi0Xyn6G7v2LGnnO32v/ePHq7HXW9ACx/L
	 kvZj+6VhiO2Jurfue2TFfD3QMA+yxhGvIPVu7vq9IIlj2M1LfUC1YRBbcwhwD1aqAYA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797350295;
	bh=/8IDcb30qHzwo4Ya19v89ncSWNbJjmGtcu/apgvh5yg=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=j1vw3OCE3+o+0rH3DxRzaSmzmYNa9p/9oxBpgPRsfmB7gcnRjGNxtvOvcxUnfBeTs
	 rHoHhM89IncfRBpFBJqNxZ9vgOez1NhiVGrPPQB57qz6vSZjSpsloWyQ8jbmkulE9S
	 DfgfoGpWW7qvGxN95aMdpYDHvGMY54Qj93g5RVHrolGbTy5puVup9xB1RpEusnKmgd
	 CG6LKwaijYJlxwPA/e1r+9a6klTiVVmLy7OtgbUloGKQe2FD465IbJ46E2GvMuIFSJ
	 vN6zHs+91tjMxzSoFQedQ+j1DiRm/Izm1g2XwEtcxRTscY0SnnwwsjyoxNlNTf2Y6t
	 zZbd+TizDnrgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0807560BAA;
	Tue, 15 Dec 2026 15:58:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B9EA364
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 21C7960BAA
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mWKWu6HtaIz7 for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 15:58:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E9B0360645
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E9B0360645
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4ED901814C0; Tue, 15 Dec 2026 16:58:05 +0100 (CET)
To: buildroot@buildroot.org
Date: Tue, 15 Dec 2026 16:57:49 +0100
Message-ID: <20261215155757.737658-2-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215155757.737658-1-buildroot@heine.tech>
References: <20261215155757.737658-1-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 2/6] package/boost: drop Test dependency on Timer
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Nosthoff via buildroot <buildroot@buildroot.org>
Reply-To: Michael Nosthoff <buildroot@heine.tech>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since 1.70.0 Boost.Test no longer builds or links the compiled Timer
library.

See:
https://www.boost.org/releases/1.70.0/

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
---
 package/boost/Config.in | 1 -
 1 file changed, 1 deletion(-)

diff --git a/package/boost/Config.in b/package/boost/Config.in
index e3ff965253..455fef4e5b 100644
--- a/package/boost/Config.in
+++ b/package/boost/Config.in
@@ -345,7 +345,6 @@ config BR2_PACKAGE_BOOST_SYSTEM
 config BR2_PACKAGE_BOOST_TEST
 	bool "boost-test"
 	depends on BR2_USE_MMU # fork()
-	select BR2_PACKAGE_BOOST_TIMER
 	help
 	  Support for simple program testing, full unit testing, and for
 	  program execution monitoring.
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
