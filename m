Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A26606A329
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QZNGobQY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E730A80C77;
	Mon, 14 Dec 2026 15:58:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0rQ9JSiPEsbQ; Mon, 14 Dec 2026 15:58:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F178880D01
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797263913;
	b=RQv4F4aj+n4gPo3jbwBXhXpCHsc2BEBiEolv0O/TTdJKGTicMRUwHfnOO9vLsG/ytlI8
	 ZO32z+RV70xlg5eh7gCvMveSf0bG2xPQPgtdyCDAkWaJ5rTliK5yxBN8f681Dp53XR3Jl
	 QwSy1Xw8mTD0ZcEWpRJ9aINHVKQqHmtq0jNdaqJp0SmCHzt2zgO+UC7jykBNlxAfC+o1+
	 +YYjV51wHQ7ILy/qGyNvyNKiLvevEDBWOvlfQbDpsyhShanJXPaB6Pio3XTJeL9PSDZxj
	 oy9SvswtcjHTQEJryTud45frUdUL4SK4CwatmuTsUMOEltcdEfkyc+j5DEkAHZW14PA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797263913;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Last-TLS-Session-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=w922eKqvddEbzm7b/qqfOmmaYJJYJPk+GvnWWRDGcPA=;
	b=N1wJXCyrmbSV/1w0i9uzW6kuLj1+lyRSvjCy55a/ypUm1zdYQwK2IZ/H+jyQMwM/ddJ4
	 a7gCBQa/ucWidJ9Jz1fAW8ZGf59TC7R6XQpJoX7ci17J/rlVBMSEfE3u3Q/eSS8q+rynI
	 OwU0bbpQ9yFFVxqS06ruVVsinSXuRSv9qYIW06ZwkM2xICexNwEW+FbDOJ/B+2wWCSJaf
	 bJLgTCmQtrItrTCZ2fYkGD1EWn0WQ0xiwGjzS+zDBPvz2Xy2gk/KpWgKIhqJX5wZBIvOL
	 EZqfPtIK/YYm1DhgagYUqAUbQU3jUGD2gFglSJZs+biYoQszXd6zYWfpRvxPGt7sNXg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797263913;
	bh=w922eKqvddEbzm7b/qqfOmmaYJJYJPk+GvnWWRDGcPA=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=QZNGobQYphfZ8duLRqXIp1VO1s4Zr3cotbbdU3eoD0QjLE3k7usdvlT/5Ks7BTK6P
	 HKPwc8kWqmTvNxYrWXH+PitxIP7/jteSHK9aWwiPVuKiDdRQNwLowBsUFWMHcKukWy
	 wOO6qyA55XUY2OF1i3rae/b3QzTUeusPPC2EIploFltec0eCSstE9kZqfm57/qEU9j
	 l58rEOudavzqup36MfTdwL3A5GROCCesv4pUATMb4B8hOMO+uaNIqt2LFPatHr7fgL
	 ZaLIHV5p3BLgjs0uFYBt6qdJsDuwCIFtVxxtZO7BdPo1oTLo+rmUWBni19UpWsrR6z
	 W0TtY0xCJbCKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F178880D01;
	Mon, 14 Dec 2026 15:58:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A95E111
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 15:58:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 20F2660851
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 15:58:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rM6v0TqnbkGh for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 15:58:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6000B60860
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6000B60860
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 15:58:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 51D6A1814BE; Mon, 14 Dec 2026 16:58:26 +0100 (CET)
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 16:58:02 +0100
Message-ID: <20261214155806.323657-2-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/boost: drop Timer dependency on Chrono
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since Boost 1.83.0 Timer dropped its dependency on Chrono.
See:
https://www.boost.org/releases/1.83.0/

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
---
 package/boost/Config.in | 1 -
 1 file changed, 1 deletion(-)

diff --git a/package/boost/Config.in b/package/boost/Config.in
index a76e00682d..d982a7331f 100644
--- a/package/boost/Config.in
+++ b/package/boost/Config.in
@@ -339,7 +339,6 @@ comment "boost-thread needs a toolchain not affected by GCC bug 64735"
 
 config BR2_PACKAGE_BOOST_TIMER
 	bool "boost-timer"
-	select BR2_PACKAGE_BOOST_CHRONO
 	help
 	  Event timer, progress timer, and progress display classes.
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
