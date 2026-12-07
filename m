Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAD0606A31F
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 02:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mo6aO4S3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4FA8080F75;
	Mon,  7 Dec 2026 02:30:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uAk51zI5pheS; Mon,  7 Dec 2026 02:30:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E73F480E99
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796610644;
	b=KBw7SUkmdLUA0s2qRNPv5ciEQEJZLBaJCFx8iceDOtnBf6Go7RGmB1+HqPoDSUuNZRor
	 R+Nk7GmzXf4Xf9ZIADdoc0bDIscicCqwg2LsvBhTv/6AstZztNUDUfMTZSnuR89WQXanR
	 YWWF1hBElqKHKXjFPW6JRSnjGUiQNkhl2ZtjZVwH+PnrGDB8l1jisn+uMb5l1s4PAEPLt
	 JzBlG7/Rh2Zlhdo+UvMJf9jr4TaM/QOOJ2SC6bA9ZV/tyPdlIiWXpQodYQ2LOyErejHma
	 RfYbKx6CTI+zYSawvOka+IPclRPoUk7p7dQobQWpJN0Csw+ZuVFN4TTYU4uXvx8Zt2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610644;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=S+Chz+MaiLG02uA8hywnjmWUMEYQNQQ7wSqtGfjl8oU=;
	b=fNyFVVUxxA6yWviQLCH5lBRJ8/I5TC6HUKlFC+HZBy+1HH1/ZXm12d6k1cn4xf8Ng8Zo
	 hYf3STZLPQtOnNgRHmXQMDJGgaZm2YRLGUd5GKd+KHcpjL9K7kRA4UgxxoN0Zu9wXDYOk
	 iddLX9YhXZEJbWE+kenIzC5/Mtd8fNXhevc3hFZK3fmo6ll0VYLWqnG7bLadmFjocppVe
	 aSfdXHYd0IjbQXUmNQBC+vuk/ESpRnaurOtHmcy+YiJJJ4mtc9eoV8kahXdk2TuyNWL1v
	 oEj3LEMEKGUggwbkf95P21lxSRP0hJaCiS6GUmS0C2ph5PP5mxG1YrhT8nZNa1U0Kkw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796610644;
	bh=S+Chz+MaiLG02uA8hywnjmWUMEYQNQQ7wSqtGfjl8oU=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=mo6aO4S3zI6CnpZO9/08nFFBpzLD1onkvNRfUdw/uC6jMGn4Pi4PZitBITgepUtGi
	 C3vlhPd7rSSTi7zcKGPoKSIyhfGx7EZnfQx4dj7gUwotCyJrNPY4uyXPGdcxq0XZO4
	 AOvD3iGLuP7TVFJ/2DRSOmrROBg/J/jw/248FtcBFmK4OPseBGJ8nWYKt+v+oY6xNu
	 UQF5kkVysMwG+UvdAOe9+/2/mXR4I+dk3rVJCaehzQ/xWlkNVgUqYo1m5nziNDaVFz
	 bIbisecXKSXi7RbizG5hmjdqN5slP1+kxFxPBWbX6bm2eecOfbMdJyYDKMSFLXi2IV
	 FWWGApOi2P8qA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E73F480E99;
	Mon,  7 Dec 2026 02:30:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 19045938
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 02:30:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EB13780E99
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 02:30:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J2HlkwcsrQAu for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 02:30:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E6BE80BE2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1E6BE80BE2
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 02:30:39 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id BE9C82C81C52
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 03:30:37 +0100 (CET)
To: buildroot@buildroot.org
Date: Mon,  7 Dec 2026 03:28:20 +0100
Message-ID: <20261207023024.356641-2-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207023024.356641-1-buildroot@bubu1.eu>
References: <20261207023024.356641-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/pkg-cargo: drop unnecessary
 --locked argument for cargo install
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since cargo/rust version 1.100 cargo install ignores the --locked
argument. It uses the lockfile now by default [1] (while still not producing
an error when the lock file isn't up to date.)

Fixes: 9a96b1e6de52 ("package/{rust, rust-bin}: bump version to 1.100.1")

[1] https://github.com/rust-lang/cargo/pull/17388

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
v2: new patch
---
 package/pkg-cargo.mk | 2 --
 1 file changed, 2 deletions(-)

diff --git a/package/pkg-cargo.mk b/package/pkg-cargo.mk
index c5cb3888b0..e81214d6f9 100644
--- a/package/pkg-cargo.mk
+++ b/package/pkg-cargo.mk
@@ -272,7 +272,6 @@ define $(2)_INSTALL_TARGET_CMDS
 			--path ./ \
 			--no-track \
 			--force \
-			--locked \
 			-Z target-applies-to-host \
 			$$($(2)_CARGO_INSTALL_OPTS)
 endef
@@ -292,7 +291,6 @@ define $(2)_INSTALL_CMDS
 			--path ./ \
 			--no-track \
 			--force \
-			--locked \
 			$$($(2)_CARGO_INSTALL_OPTS)
 endef
 endif
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
