Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE49B606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 10:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nBGeQS5p;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Nho4Yag9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B1E260631;
	Sun, 13 Dec 2026 10:45:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LlePivkLA8FW; Sun, 13 Dec 2026 10:45:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B118560659
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797158737;
	b=jdx9csxBS41bLxSPWpiWp7JxbqCI0G24wGLcXy6AE9qzDnRyKV67J5zbwVL925APNqHt
	 qjMuARGcL1Liaf193NCsbMFlidi3tR+FOxlM/uOXk7L4ELXk5IpfLQ1/t4VFg/a4eEvEY
	 Ll0uO2ApMxJ9NqHms8utGHiIKPTSb7emNlMGpznmtT4DMwty0WaaDpbgYg2ygQN+MUn8b
	 WT/6PfCAnDIQsL/JEyUCzuaDvmhFtrADC5mh6e8BjQD59X3UCcITWt/uvr/eYy5N0IO2J
	 KjJithl3ycq8u7aMXthTPC3j1Y9vPY8mX2nmItTFWLMwsaf/kFukIObnp5VeYp5gXSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797158737;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ci+k+Tvc6wBP+Z8aIkGu+7mCRtjxQ9Yb0On5OqINy9o=;
	b=ElrZunHuIczBZACEZtNngzYiicaJvt4UHYSx0kxtQiJJJMRLO2HbEBvPSZ9VbHL7l8pt
	 gg8fnoDAfXNMLPkAk66OmOjWCWvIwrgWBTSa52If08bwT39LgNhaXZD8Ol08NPlu6zxsr
	 aLiY2iZOrl0Q0jJJViTj1tuvYxIWPjmjz1cj0jf/oRbyh8xN4FaOaUkfrg/uoDyLSeNL/
	 evq0HoQ2FGzIAK/yQqXTBEmhuNGCRXkSKb1dXjYGFpNkGnonO5cgKEEfIl7Udgu4aCNYA
	 lj62OaBJxOajSh8dKI2Q+FblSmOGgvRKiFcVpHF5lvHnY0weSwctK31EEF+/l2FLn+g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797158737;
	bh=Ci+k+Tvc6wBP+Z8aIkGu+7mCRtjxQ9Yb0On5OqINy9o=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nBGeQS5pi834j1AJtYCGLU+2Vse6xtcxmnqqbr7sCSQnUkMawZN48ZBwNX0phrzxm
	 9ZpoLqGdzdII4nD72g/EJgZBpprX6bpbulX76X3Vnftw8N2ix3/oMH+oTRpU7Pp4aV
	 xtroT9Ogu+eMX3rsbYHqpPnSKv8Smxhf54BGfoGtfjaH3VUpnsAXdI6PMeO4qVcg5f
	 igC+RJ/8D9/GyMuLpAybjHh55/QHL48Fw5qQA6I9xE2/LdTPKX6egP8uAWgUI2QDjM
	 slLtz+oILdoRtX1P+pBHemDrx748VRD/TjuT+4baO1D06rFc9IPf6mIKgv5cFq3C3l
	 drQn5AtxB9iGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B118560659;
	Sun, 13 Dec 2026 10:45:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DC34F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 10:45:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 241A840733
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 10:45:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hKRn7i07gfGc for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 10:45:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F19EE40707
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=Nho4Yag9
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F19EE40707
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 10:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797158730;
 bh=ApjgS1ANmZY0j0f6NFyIaEyrQWp76sZKDtH3pSnhYcw=;
 h=From:To:Subject:Date:From;
 b=Nho4Yag9Cik1DuEa1UfLq+00DDf8A7gaIzYIAZswr3z3BMtZ+1O2tU8QOZ3GCCQjL
 djBi7/BtLbPEPVTfsT/kGo8sti5FdKZmhmxqqoMmMONeidJ8TW3nEoXuJPbJd62mOy
 VE+jzlY8SPmNn7mnp3B7hRbRUZPvVc3OKLYXAFbpL9bg0ADhUwrYzvo1fphhpk8Wem
 CslzUxE7YMEdKWB3wFd7aWiQAM6+X8qe0ubC+XzlTQBQNkxrghMcdAWNRyKgaLoU1y
 q5IFn2y3qGqZlLvM6X0CrG0UZCnK7yEyaV//PDYoxPLXKF9S0xwvKrXNuWssSTb+/N
 fqWDJewBzx9CA==
X-KAS-Sym: v3:f51bdf72230551df:BHJaPRi1Hk8IicgBgwiCG6D6DtwjGFyaOZcdMz9u+NBJU
 B8F7Wg4a8bIwaVp0JZvbmj5FoCeh9Mn5JMoKjXv6ByGr8oAY5JpcVuk7w24AmmJux4fXoLYm5Du
 /x/itmGwv5pwH+/liFlaZ0WLpfN2bc3Wg5lve6aR+Cl2NqshV0aWuOiFzM6EH35UC5JxmxgWXO1
 VLUB/tIXjewJnCY8t4zmrUsLCqyiK9Galwu1A623L94ScTnhGcUt53R1Tzn9xtngaw0TFe27AeU
 NrGFSNqh0d+aeRGtLKvmEAzsj75yNkotWpOz1RmEclaiLYJUHvAAjq+zV8c5OuLhab4xIQJg==:
 6rP8FM9FgBFym9+Ma9DaanP9yAVwm3ESZSMtVbGhJIvcBE1glxXJma5znErcEQos404MApVS0Tc
 EpqbWPhQOQYU0SanSTaYxHdnCvECW6ry2jWtby/4ObM1KjRbwdNHKVj14F9O0COEDGTMDh678N1
 hAr0GL8swfK9p6VJYlxNawiLPwmRLycIMo4Sjah1LUryfePBig8VrMs7jGbQYJw6BRRl1+g+GfV
 N+FLX0rSS9KMIZw5sV9g4QtwcSlOFwEC1ybJ5T4ZOYtMp3qGaguPb8hK8K7jzYrysv/YxvORRdI
 eViPlM2JWyicSji/u/qqW5HjVicTSwo2Pw5JvpjYFvP8H1sBdgeZcUNqMnAe5nbXTluMh8ax5oe
 sPEFsHYqqJ83nAhLMhVowv6ZL48zuQoLFv22kOZxYNaZRDbY+9U3WJGeeZZ3gsKBVA6sAXWIMcR
 ccQlTF9zvDTR7b8S6l21esYnAHpxmZPjzpvveeRFvRPTh02XnAdpWpHdZcI+VEdnOK9VOeIW4d/
 vx7QEFTG5JXwwPceayxhZFUQHdG8avWN3O7AhNmq0qo+bfIYLAwrobXJDc9Huxx1r3kg0CjHuFp
 sA==
Received: from fli4l.lan.fli4l (p5b3a086d.dip0.t-ipconnect.de [91.58.8.109])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 25559A4C3854
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 11:45:30 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:40252)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xch57-000000007NR-31Qb
 for buildroot@buildroot.org; Sun, 13 Dec 2026 11:45:29 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 13 Dec 2026 11:45:29 +0100
Message-ID: <20261213104529.71094-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] Config.in.legacy: remove double comment
 "Legacy options removed in 2027.02"
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 Config.in.legacy | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/Config.in.legacy b/Config.in.legacy
index fe698eb968..0dc1de953b 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -207,10 +207,6 @@ config BR2_PACKAGE_PYTHON_DBUS_NEXT
 	  longer maintained upstream. python-dbus-fast, which provides a
 	  drop-in replacement, has been selected instead.
 
-###############################################################################
-
-comment "Legacy options removed in 2027.02"
-
 config BR2_PACKAGE_DBUS_GLIB
 	bool "dbus-glib has been removed"
 	select BR2_LEGACY
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
