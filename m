Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2BD606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g+KwULmv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMHvK0be
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D911E405C6;
	Mon, 21 Dec 2026 09:17:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0gX3YPw2zvka; Mon, 21 Dec 2026 09:17:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 90122405FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797844639;
	b=G+7cua7GCeaiD5iM3kyTsiLahwWAPPzmRsKVcHRDoRycrPVQaVmQxGAyfCu77lT0Ap11
	 DqzRtQ88OuZT24tJJwhDuJS/jG7dLFT6wsG8TazBlOC7YuW16AP/r79KuVhEYptwNIxN4
	 Mnb1tKobwjSt44yeIdeSDMeI+uLwhaA96ZujUUVeVLbc4Os+P4hoUqIHT6DWAmN52C5IX
	 Le0csMRqPt6LR8vQSi7o1/YvIsFWWDfsNgnGgz35Ad0oyhUwYjCkGkmhDyHEQK91+zOjl
	 nt/rstj/GqrvENOd9zXedyFIYU1Nq8PB7lYAGEhk2gxun0YmMKCBwTfX7XXqgsNTTZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797844639;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=2lvXoL4Gqy3oeZj9jFeHFhTrJ59uOfZJnascSEQtFcQ=;
	b=KEBjhSoLdidqImbEB2xVHkBu1yotVda++94igCWkyvpO/Mze91GgJKYXYkn8O1uTfrE3
	 pJN9g7PdHTETpwqujfmNkfBe1u5B4wtnQCB5y6A4vPcAXICQVlFr1G/YJoNNGsNeMpQf9
	 UOqaBItIU32ZITTQThe7N1NK/7EF/VvaUDju4etqRu6es9jM/jueHyfPeKtWfZJ9Xgw7d
	 MzDKPBN5sOgc8rfMH6YMhC4a7SnVRzAcUu5HtTuCDt2o203yN04De8S59YChloELtp8oI
	 D0EZMqDDTs6jZB18vDAAeNjnX4PYM4e5Ua9Z1WlYV2Vc5CF+kIVevjuX+S8JAEcHn1A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797844639;
	bh=2lvXoL4Gqy3oeZj9jFeHFhTrJ59uOfZJnascSEQtFcQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g+KwULmvFTSSGLteUgTeyiVj3Ad2xDekPoHYSrbqR3B6uu2zeqRhzY1oSB9r+2aPz
	 6W82emyqZrEVjrJIC+G00pRjsOveZwOe3pp0UwR+b44ROEXe5R1UIF0/73mgxk5xTg
	 Vbu51+zWNvBk9AvKQeqgR/W3+cFrSoqeXIxwaXNsWV/guvUDC4Dj/ao7lHp/0K2dfs
	 h19/TyMkpO06nEdXyphjvg+Qd/WlcThelr7jXuw8yibn12NPvRyKVlrF0xe1kcN5kD
	 trAgmKiDn0s5SxHpQdt/OJpd7Mg0QVDsYNCATwnL42guH0SweXhhoWOT28ZX3A5AYe
	 khw7lPjcrG9YQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 90122405FB;
	Mon, 21 Dec 2026 09:17:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A33CB1A6
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 957EB80CA2
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QawDaX60c4Lx for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 09:17:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 86AB180C8B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xMHvK0be
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 86AB180C8B
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 09:17:10 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so25984495e9.1
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 01:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844628; x=1798449428; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JjEAO5e7sxXPI8zPHjaJP2LkD9sbjAf4jLk1UTGunGU=;
 b=xMHvK0beQqsaAubd/Jp+QVE9+TPwx+PZzSwTYkUqTKHmnLwBMmVHR3K4dl4QCteNJu
 IPptp0iynwDYIiTETEU3cipmldcJ3ng8vyj3IFHXpoU0g37M5aR0kaSBx1M2We78JM/Y
 QBHA856pgcFxDM6x8e7w3GFIo6IDAXNDvkAXUe+IFU6ORp0AYKP0sjjG+kj4VLOx2kSA
 qHm0tUB39ENclr/2Vfs99FT8Sy/Rv5Mou5Iol8CTTCl9JYFWzA10J4F9+uJCJMIut8mm
 DbCz/Xa96s7muHbDoYp2uJa+UKZJZ6GCoqFpO/TOdolnMTdAHfDDw9yCRzQU8NujkB5I
 0FcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844628; x=1798449428;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JjEAO5e7sxXPI8zPHjaJP2LkD9sbjAf4jLk1UTGunGU=;
 b=0tR3gStIUoKpTwlwUjVUR/DWBwxgZl8RmOrFa5+yeTbaeYKMAnbzJv4nphvl/yLJ0n
 Nw6THwQBqOVRYSJL6yDRJd3q2JfVbCLbjQrWPCX9FRWj7hXQ3QM8r3sIcewo8HGQrMf4
 pQR9gi1haNQ74nhoESnvIQ8QfgESnp9uJGKIxmh2tDIy/MV5gsJzbfSCK6YicYl8YF4/
 weMuU9J32gzseCQZTKpxoK9wNJ87fxRk6o9MMAW++AG+foS1frGd3PtqnyO+SrOJWZTZ
 p4aA7xbuMGA1nF/q7SKobvmU/yNgo0+c273RQ4G+wTb+KhJV2fGUAe0OuRFYYxJmgakb
 gI7w==
X-Gm-Message-State: AB4q+uFjNdabDmgf5AR6h9UFtOfruveBQbtB6WQKRmIsW7uhY5PqRh6m
 ckKiT4VmQkh+zbhPE4WCjbNWvxIvzdLyDAyi9Cl7tY6GZSAuoJq2QoH+fve4RA==
X-Gm-Gg: AZFdTZchgBxSg1t2mKzHt1zD32xiMjhZbD+JVqBhny/bxQandlp8nJ+27Skq605+eGy
 Ol6Qnf+t+rCDf1w8/R5+9DtwK/Fzn/hfKvxwDlHfHdfeuMdTLBap01nqr5Fw4eHf3jLNUkbhHBT
 iuZEelfETRn/kjCISrJcjooZHkXjTl9pHs3EggvJZ2uiw8Y5OAOrEKB1ZYW6olRj4L4qbzJWKvq
 hIICmdT0o6Jpr6Xw3dLpRoN1UcJntlgodjETTVgN3HexWpaIO9LOqNC2y5LsaZ0uJZnJUZUiIfd
 ug+K/VzqkDxE4DIh0uvdIteXWjvIGp9vuZbxtPDLQuPzKW+76E61qB/Ar3RnPBy0DrTWE/HF0bp
 wimZ9lO3aa/F4p2S3I73sGU3+7mU5CIJ4QPYJgAytENqHi7JG3gvYTWEsp+S1lMHZp506NlZUAO
 M2PK382u4RGN2caCPWUvlzYQRMzhAIUIcMik7roSo+NOfwMcdZ40kiB3ZA5eXFUB4xNYXS4dDMM
 NiSMbw924qyTypan9Fu0gGcMtMHTTvjEp86BjZ/RVQup0C+Zll5QxUIeW/hjvnkPRJoxN+l4rvG
 sZ2iDt3fL1T6duSay8dmn7/AKjqo3BtpOInuEQRf8Wn9xsismGeNRenUhLo4iwiK8NnvyhR5I6R
 G9kn/K/rGZY5exfzx3ZogUUrADDfS/g==
X-Received: by 2002:a05:600c:8b6b:b0:4bd:c706:71c6 with SMTP id
 5b1f17b1804b1-4bdc7067967mr14905905e9.7.1797844628567; 
 Mon, 21 Dec 2026 01:17:08 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda84c0980sm98629875e9.1.2026.12.21.01.17.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:17:07 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon, 21 Dec 2026 10:16:54 +0100
Message-ID: <20261221091657.179589-7-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221091657.179589-1-francois.perrad.86@gmail.com>
References: <20261221091657.179589-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 6/8] package/hare-xml: version 0.26.3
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/hare-xml/hare-xml.hash | 2 +-
 package/hare-xml/hare-xml.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/hare-xml/hare-xml.hash b/package/hare-xml/hare-xml.hash
index 25c1f3c1d..3dfb2ec53 100644
--- a/package/hare-xml/hare-xml.hash
+++ b/package/hare-xml/hare-xml.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  56703cc20f70878a02f37967385e9af3659733b31c91c5f34cf819d235a20a28  hare-xml-0.25.2.0-git4.tar.gz
+sha256  ef9c83a9c4393be49c65e24d2003ef98e36c401ab95e051ad262c16cf392300d  hare-xml-0.26.3.0-git4.tar.gz
 sha256  be782a711236b742d7231a4a9a15ca781013e61dead0d6908105fbc2cb38a317  COPYING
diff --git a/package/hare-xml/hare-xml.mk b/package/hare-xml/hare-xml.mk
index be30fd934..8b2dc7bbc 100644
--- a/package/hare-xml/hare-xml.mk
+++ b/package/hare-xml/hare-xml.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-HARE_XML_VERSION = 0.25.2.0
+HARE_XML_VERSION = 0.26.3.0
 HARE_XML_SITE_METHOD = git
 HARE_XML_SITE = https://git.sr.ht/~sircmpwn/hare-xml
 HARE_XML_LICENSE = MPL-2.0
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
