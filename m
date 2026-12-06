Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16887606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 18:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e+znRa/N
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DDC1580F7B;
	Sun,  6 Dec 2026 18:55:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gXMuwYI19WAz; Sun,  6 Dec 2026 18:55:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F2C2080E2D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796583353;
	b=k6lYOtqUqqFGaFSGrO2jX+hOQfFnAB/Snad+NMyYAE/98H1XYXEYPMpwognNraT7md+j
	 LZfIttMRIUenhAU2XlEQfPkt5Jg3gdpgUiTU4f3z4vyGQjNikViv3r55KAUPQaxySGLHa
	 nUaXa0U9IEIoiq9jaPdmeE+8ACPvwIjAxQZsH+v53uOb9ld0TLGFFxWtDLsT6VQm2UfLH
	 SGPpIG3tiI3ZDHBfAL8Y/0iZIRBfIsWdi72JD3YtBs1CylDZEz5uDo4bh0Xj2cgi+mreJ
	 2Z4NmMFm0Fict8ivxy1WXHPiR+QJVVVP3u5h/KpDI7oZmg+DN44E2MbsxVw6XgZABkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583353;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ofr5VK10Tq4mOy2vcKe5KTrKgyT8h5z6XBEm4PosOuo=;
	b=rNVQDfhnQSfu3un7bgvEsRzEpoNQhxCwfcjTlKUynxPTak4S/K/w2j4+qHxNA//vnseJ
	 cZDDUBHz4bzTY/p/BI8FpZ33IFkI8EJC/pD1fHx/0EkNHFgu3CbB8Kfgdk6ugosJADOkE
	 Xb4fjwZwey2YVZHvgRQIMRG8u/NSS2lIJdYJ3VT8UHypAOKsiJhrhpWRL6Yic8RNLIeyC
	 wpKqh7tQ1jXiUFRNv/jrjaJFCg1wTgs41xpKuU4p9bBsaUV+OUNGUJG0qgPq/IQ5vMbMk
	 C8XuyFveOi6fEG1CDKNCsMjdfsfUXHayCnI4VdHVSvb+TuTrVxQt9PcI/X26C5mz+qA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796583353;
	bh=ofr5VK10Tq4mOy2vcKe5KTrKgyT8h5z6XBEm4PosOuo=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=e+znRa/N2mwBg43waWFAgQq8WXa0w330NwmnZD5Mrwz++7ANPZS0ut22MU7J0g9yn
	 ScKeOz0W+Iz5LxB23nyrsIYw2mWiC21DiJTgctsOoE0QDj7aCzlRhItWcuHen3R6aq
	 XDsFMLetQ/wlsKwa8WBAqXpgjiVfSsp9okzvdoERrX3K613lo4jh2Q0Zix+689r/R4
	 ABIvmqlKT8IMvaOV+Qg2MEn1Uhb03U9+Yd1MHvglHDG4EGzSD3NlKZ8BmXtyK3ugMU
	 lBBvN25DQCXcjE/MdTyTehMh995uOTlq5RSohkQFRSjxJZIRRYZCZoidPOCSU0/MNA
	 71H9/95SCOllA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2C2080E2D;
	Sun,  6 Dec 2026 18:55:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A94B5E0
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:55:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8F01240116
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:55:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CaY6XvUfuPIu for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 18:55:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E93C540079
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E93C540079
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:55:49 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796583347; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:ihUhd5inHpCtwJkx0LT+Gn913Adv
 nJsAsb7zcW5wekxNA0EC6VP5L5fLaszzx7SEsDQ0HrGqCFkmJRgODN8Fn9KqFcsOr3YmZAZfjxI
 RivNo4zA6HvDszk1xbUZ9l5I7y2vm4VsRKzTfQobxa1Gql4APSkeCTrBsPazoxwj62LVIktLh8C
 lyCGD6tjHxSO2skUTcMH0lx+xUFgO35bq6FmrcytvofX1Dfy5wJVx3kBIM60fUNM72iVkLgeJNz
 4Fua1TWWNYgTQtdOl/cx6M+i4d6DAQCRXFucvAk8DAgIZhaisnRJH0Seo+e8mUcH1TpgOvd7rZg
 WGTLlEiMrKl7kw==;
Message-Instance: m=1; h=sha256: Q61QCFmINWrsfHl3BelchCTjeIU+Ep2vMVO+qka9yuU=:
 D+a76GCg01Q0jj3Vildeb/fjb9laYZc4H4DtsQZGFcA=, sha512:
 uxprEuubCqTGT9xUrM4wqugvRKpJE5oUJdik+AyqFlcDEWVAAmjDEhrRMI9NSpklXOKcGj8DvUP1E2WD7w8lgQ==:
 wHP01nPOMbZ7pKrG4b5sO96mQ/A52fCp3itX271Utv1Q6n1m7ilXh4RecQbUCYJ5gRRL/4sBHJ7mn9p+x4MMow==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MJE27-1xuPW41JGd-00MxdC; Sun, 06
 Dec 2026 19:55:47 +0100
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 19:55:45 +0100
Message-ID: <20261206185545.368893-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:FHx1rQUrGNZgXettrzwgChGkS5Di0j7iHdvvcvxUqeG7K2aVHAQ
 GJk1IvBTyVA8NtQ0V3opVAvsWO6gCPpM5LiCP2JwAg9Fg5o5oHyrmwKaIbbuEuxTkuorysS
 1r3Uch1dg9+eXNJ/ESp5AFcXusHcEkyu422+9AEdCQSbQRlNP1z3ZlfvjLuxJ8B7+0dJf9O
 hBRDVQYXUy88y5EfmJ6KQ==
UI-OutboundReport: notjunk:1;M01:P0:u7krTMr4SJM=;qjRv6zFn78irK3z4x7ajbNn3vL5
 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
 9nHVM+NM5eK0=
Subject: [Buildroot] [PATCH v1] package/libpcap: bump version to 1.11.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Cc: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 1.11.1 (for details see [1])

[1] https://github.com/the-tcpdump-group/libpcap/blob/libpcap-1.11.1/CHANGES

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/libpcap/libpcap.hash | 4 ++--
 package/libpcap/libpcap.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/libpcap/libpcap.hash b/package/libpcap/libpcap.hash
index 37d2a7553e..2f3c75977c 100644
--- a/package/libpcap/libpcap.hash
+++ b/package/libpcap/libpcap.hash
@@ -1,6 +1,6 @@
 # Locally calculated after checking pgp signature
-# https://www.tcpdump.org/release/libpcap-1.11.0.tar.gz.sig
-sha256  596389bc8560ea027dff9db8aaf6c173d992366d9aef4baf5d7c6d180b4d49ad  libpcap-1.11.0.tar.gz
+# https://www.tcpdump.org/release/libpcap-1.11.1.tar.gz.sig
+sha256  7985b1d20ff82c1e384115038046e0b15034648c6f45c92e08601d4ee1b369ed  libpcap-1.11.1.tar.gz
 
 # Hash for license file:
 sha256  8a54594d257e14a5260ac770f1633516cb51e3fc28c40136ce2697014eda7afd  LICENSE
diff --git a/package/libpcap/libpcap.mk b/package/libpcap/libpcap.mk
index 615ec9e251..b452d7a562 100644
--- a/package/libpcap/libpcap.mk
+++ b/package/libpcap/libpcap.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBPCAP_VERSION = 1.11.0
+LIBPCAP_VERSION = 1.11.1
 LIBPCAP_SITE = https://www.tcpdump.org/release
 LIBPCAP_LICENSE = BSD-3-Clause
 LIBPCAP_LICENSE_FILES = LICENSE
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
