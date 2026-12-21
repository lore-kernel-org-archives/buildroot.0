Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D074606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZHpXAMDP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xP9OIosu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0D5076068F;
	Mon, 21 Dec 2026 09:17:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CnViS7MT9862; Mon, 21 Dec 2026 09:17:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AACE260641
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797844634;
	b=a/dbQiUT0TWQu8Y/gKzPaZ6H1/xY1A0lsAwN3tmyfLMmsVWdIhjc/1kt/eq2hvoJ7VoE
	 AE+LjpewAQd24zBAt3anBVUzKSgHShcuatkUGafi3E2JQ+4q2MeA7imFGEZTdyLPaMI1r
	 sjXLWv+j5Rr44VB9WEqjSzPlUtVOHC5zokf2ZIQWmh4CDr4Y4RpG4snAfzp7WpFmFIqFB
	 8uWzPq9f1AsbZqWlJqIOi/f4T+2qyprSEBizSklZt+mv7cVBu+X+l3YMExaRvNUVzbWFm
	 4gjERgKSRWPubPP0BzeqPZXckqphdrgDLG75KN2MyLF3QqMmEwqDY132D+Hcczh0o+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797844634;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=yqhPFqRejhnCB7H4h4eRpd0uKNrqdy7LHonsUqy30wM=;
	b=i2HfBMuKu+vawOc5o+KfSFyTCnzI3nBPwxNSjFsUf90b4xZsvZgSG7ovcw1zt/pIDy57
	 I88GKbyWVSASfQzA1o/CKo2/J5DvjrlGGvo1yQoFibJl7bqthCAZ7KkAAdKlFevcTEwIe
	 v5AXayE/UNAHcnOz4zpqTF0c2FyGg0TPDwmUIZHbB5uikQ8+JJTFFJinRS3uEvETu2rWh
	 G/mT3MtsDC5zQALP3iCjrO7GKSddwC980+CxzFId1ANQK2pcsnIfXRHg/+LUjYBvkT2fp
	 f3O6UCqWaZueZL8ftJb2g+3mLQ2auN99wEiHlghdv7bEXV5PGJBo/eeXLXHnf+EQH2Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797844634;
	bh=yqhPFqRejhnCB7H4h4eRpd0uKNrqdy7LHonsUqy30wM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZHpXAMDPmQS9GaqRzwftuYehJGO0mE72ULjWUTB6ZbYdTsnQD9W4ZuXuQKQ2uhKbV
	 wQr/DvVEM+kfH+iQ8EBfY/woWKl9/5go5XXNv4U8u4dcKO1qhzP3lb9YpdZ6ZbBjxj
	 VDEr+udi12IqaV/JzPgCVjwweQxXPG1S8Y3Brl4OU1wqPzyb4RTu6QXU2s5z6Mqffn
	 AwzkLp387Ig97EFh3v0/u22uGWG1B+aruLwjzdFIoZvJ3ZueqrFo4IEpzXDTrjZ36N
	 QL0ZtrEa+lTNoNdSOBLzXqEIBWrqT70jGOFcR0i6gnKp/eGknXct8DsAG1aQ4dgORL
	 EFARyM1Id5wrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AACE260641;
	Mon, 21 Dec 2026 09:17:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B8FC1A6
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F1A5480C8B
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TodDgErx8WBH for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 09:17:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0052A80C9F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xP9OIosu
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0052A80C9F
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 09:17:06 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so2504625e9.2
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 01:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844625; x=1798449425; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vfWZs4MEWR9ESQBpuTSjiZOqZGN8TaDwtbmBpBqc3DI=;
 b=xP9OIosu5yUyqP39GoU6oz8GWIP1FY6QfM3JHxr1yeBR/wpJyIsrqNlVEEHS0qR658
 CvzYzmF2wZPn9K+nKRwKxYp43GFIL7thn4hEQpIkR2XcUYrv1ghfyVwkh5CITBcwX4X/
 5h/w/hTixe1zvehSGcq4HPnyujgw+kqzURZJUg+yAHKqRG1DWYNldeyzksGa1No8DT7X
 A19lTizP2pxJukqic/ss2mmfwpQxWJevd0jl5LT7A/HvP7x5KNUUxfOuwZYMxe3BIXyT
 1sIi8lkJNHqXorDbTW9YAdJKokI1tXrB/ieLA/FuZWjpInRY7zvo8G8DaqBK9Z/DfLhv
 R6Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844625; x=1798449425;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vfWZs4MEWR9ESQBpuTSjiZOqZGN8TaDwtbmBpBqc3DI=;
 b=VTq5nR3sJtgqxn06I4KHWFY6RB0G/cWvmVEde6dwKODCGfTeAhWOy7L0pxgVs4/mjS
 s1Z9RdKB2SpYf5/ZHHLNmt6ySgrh3zlABzCOehH7UvouwxrNjp8yYjPPUkN+gO1u9dwT
 3J5Xeyj51BfsNRCmYPMYETPCkTgH1m63TN1gpIe1RRfeVkK+ek/gbeLk0R+dfzZdl9yb
 qCmqie6YHjDdTdx9+M2QYVwca43Jtc55nBR2HXtWm7kn6KLYTvspN79QZkpdH14BZj//
 GPRnUdZYlucpi9u5K1OOY1OejTQNUy3MvLXYAbIjEU3CnqjT13tssQJgYDP6YKIRPZQL
 XODw==
X-Gm-Message-State: AB4q+uGyvhaStX0uR2JYeauuPojl1gpozpG2zZI7ihasszDOG7qhhe1P
 RUW1odozq/gd2GBxcM4GCstXmgktb0B9bLpRpLaVGg9wtkXTGPyHBGexk3Tl1g==
X-Gm-Gg: AZFdTZf/nMKfHv64E8wkCtHVE/DM5k7IU1AxJujGc0iXWThHNrbCaLte0H/ZpZKlOsM
 u+BKoRBHR2e7xsVerZ+HMWw1mMQMlVnVmps5Gki5XmHN5DpINvwHuRYGxkq0AS6GZOhCuJtTcBE
 gNwNvmtrwAZ30uFC/tZTMdQb+/TEUlCcVbXNXCAp+vsWzRB/dV80qzxVpP7/1X4CPOTEPwLrGRd
 Ajfc6vk3qBq5LGYJ29fZ6PtiKo6AmIZgnieCK5ovXlWDOiHJqoWxbEgzxVuHz5Jv849Mccsx4NM
 Yb23XNP7AapmJbKsBuJI3kUQnzEg/rreghT1CvWUm7lGTZL1W4g3eFtcP7nb3guSLCsyOoK/RCY
 2IZq89J/D9C6lsjjNuS6jYauSmwlqyM8/5m1f61Y/1hF1KZJQLvXFKiL2dcCFSXp+gEUTMQPbMY
 vJPwx5ZZYN+Id6pZ+jiqMJTNH7ddgkp28zXytxpp44p+OLThG5QbfIxMD9lsRz86vCcK7j1yM1U
 zfDI/burv7sTbdUTf9UFXPsPSiArIFMKXpgzBdyfoT/L3mlHUf8Hdlp8GADinY6Fsv9UmtKGf+N
 vDvF+8/rEGw1TUc+pU4U3ToM/rWGvxbt626u6DIlZw4VbYNgo/fPfU666JNZ3eH6MG/WM89yd3y
 Opmvr3/Wxkl1bYXhvci3O6mg7mVA1og==
X-Received: by 2002:a05:600c:8b6c:b0:4bd:a1d9:f159 with SMTP id
 5b1f17b1804b1-4bdb254037emr102694555e9.6.1797844625159; 
 Mon, 21 Dec 2026 01:17:05 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda84c0980sm98629875e9.1.2026.12.21.01.17.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:17:04 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon, 21 Dec 2026 10:16:51 +0100
Message-ID: <20261221091657.179589-4-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221091657.179589-1-francois.perrad.86@gmail.com>
References: <20261221091657.179589-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/8] package/harec: bump to version 0.26.3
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/harec/harec.hash | 2 +-
 package/harec/harec.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/harec/harec.hash b/package/harec/harec.hash
index 0c3679bfc..b2bf27dba 100644
--- a/package/harec/harec.hash
+++ b/package/harec/harec.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  5581bc16dcf22969c7d33b0f2a9535ba37d4cf1bb39dec252e98ff2781175629  0.26.0.tar.gz
+sha256  524473dd26b27dd9b0ce895d4658d3969ffd646ae7fbc0164b36d6cbe5b5a94e  0.26.3.tar.gz
 sha256  3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986  COPYING
diff --git a/package/harec/harec.mk b/package/harec/harec.mk
index d439eb3f5..26662f9ab 100644
--- a/package/harec/harec.mk
+++ b/package/harec/harec.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-HAREC_VERSION = 0.26.0
+HAREC_VERSION = 0.26.3
 HAREC_SITE = https://git.sr.ht/~sircmpwn/harec/archive
 HAREC_SOURCE = $(HAREC_VERSION).tar.gz
 HAREC_LICENSE = GPL-3.0
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
