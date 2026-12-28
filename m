Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02914606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 11:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fAvj/ylo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C7973808C6;
	Mon, 28 Dec 2026 11:07:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZR7-0z1tkceo; Mon, 28 Dec 2026 11:07:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8389C80A55
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798456041;
	b=WxVWu1pvHpsImuuPjokX6rmBUlyfgOZ4zIHof4rGwfuHAQ14WWksfnw9Itwe8F12FuHA
	 5s9ko0IzM2RLdTWxkE9AzGb2hJItmGkWQGZ3DTraHdzH38I3muxK+a9vpkTFIR3/bjJBk
	 rkZWrAKSnPlMr5hN/s6E9UTIDOy7ujeM8cwQ9n3EaRUQnTH0Ffb1pa7AZnYDvxKZGJPk/
	 w2eH8SAThiY23jhMim2RaGV228SxXVq07t2SLx1Ck8DWEPOlJT8vzxtyio2WVyt2jcYtA
	 Kum3aCJSlcbcD5bRkym3ZGFWQd+ErnYYx9E737PjAQ/ORQauLlEPH5JYV6jr5yJo2QQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798456041;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=adLoQ7UELxQsRrx5iIsZ+lrBuYAaCSDMSpnxJKm0RIE=;
	b=GMW/N8J6W3TSYzlTAcT2Ht5kOQO7DMcCsHs4j8f5TS+q6hS+MP6hs3OPAmyrs0BsElM9
	 Mes2pPb2KNMFL0roGXPGglVSNnxtdgPJu6a9zFMwsIb3xDN61zJ6r6BjjrH42uEG9fuxe
	 7WxDtc4FsW8YKrVhL59+IWECoT9w9cZIOunM/eImAucKH4GI/YjMFjrhaH4LUaLJ7MUEG
	 FQs1AGpvgXmGLpluTaLlMEwtp9h8XyfB1uBGAIh0c09dbJKqE4tBJdhn44Vj7Z1oSzgQ7
	 datjAEtdKuozs+v5KVYNJvRC6kxAD9LrZQUEKJFVRATXmM5Pnamj0Qddd3ILj9iplIg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798456041;
	bh=adLoQ7UELxQsRrx5iIsZ+lrBuYAaCSDMSpnxJKm0RIE=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=fAvj/yloLvSbQwTdHV2O2XoqsDKsFKW9MPJkT14EJ/zcMJfF7C6joTKYhbEZqw4WL
	 ZCJsTHw4LLWUOKmnnhwMnW3G4pgNlJHCPmu/aI56029yNnpD943Qz64hG+QdvOyKSc
	 30B9JB69zpltkfAwMDlE9mz6I4o9flS9yZloiGhBRhDbm97fy8kevkKZmm7OHLFs2y
	 IjxMDvhnKFZFhGeGjr99nA3BuxQmSReycEgZQQa28YsL+zzj3AXSd7JVAddI37Mtgh
	 0piKCBHkR8DLyNHc6ElpupOOaSeMGvaoyF4M2OMH5LevFtSEk1KTlhPBFMYAoVeW5+
	 4l6RhK21sBE5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8389C80A55;
	Mon, 28 Dec 2026 11:07:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BCBD1A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 11:07:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 61AFE605E5
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 11:07:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e96UwcDWIDT3 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 11:07:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4A7C1605CE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4A7C1605CE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 11:07:17 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798456035; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:HFRgqRwsYxzq2FYOoGUwfIgcdBD8
 ZLEYBTYuIAeACL/aDwzkn7X9V+yozQ9d+WoZJrdazHmKSk93nDD81w+tD1WYeHd+/DuMxpCIC9T
 g2efSmXpxhlxPDeE+kZ6c1ppFrYcs6KB22F3/RsTky0Oz5uln8/gZU4gs8FZ55mRiE1eH6EZPSs
 qTJEkANvr495tdLEoIS4CaFwAOCo4Dt+uNuwuEja4Z5/gI8TiE01VlmHwgdTwIX74iaN5b4o8u7
 k3jBqZlO6ItcYUggE94Xsp+6f4hCfzH0/FyGbAm4iJHVqYVvsq5WQwMwWIwHhEPGlfBsAIcI2YT
 OQmMFaCXGLTLsQ==;
Message-Instance: m=1; h=sha256: iX7joTZ5uwZVgs/+I3Yhbgaoxmh4p+bmbwOiUOe/A2M=:
 YICVyBcSLQlHUYyiG3kgfI9UOYfyyy6l6ybOUsRI3HI=, sha512:
 uAAAM1hNFbqKLMmBoH2kaKysb1sxEVXyzBIP0tnI5UiZKrY93kLGB7NWfUYGeh/K52nu+L+hZYjXDtKQ9pPqQQ==:
 /heUX8MoUt/pquys22nLIsSo9vifPwFp7llBXRjQVbh97V6zVN4lK3FTqzVCN5ORAylUVOHpjO/H9mHbRRzZdQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MqJmF-1y433B2pOd-00qX33; Mon, 28
 Dec 2026 12:07:14 +0100
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Fiona Klute <fiona.klute@gmx.de>
Date: Mon, 28 Dec 2026 13:06:41 +0200
Message-ID: <20261228110642.227694-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:V5VtAJ5ZA94kil31he2lIhr0YiwHu6+0NNnrf0xWCmC/r4wJgJQ
 w9O4K/oJBdzozgHalIkXDZuvVvXoExvXOTpqyAsLQKUr395ParLXYvofBnhABw0PCY6Gk6s
 HJ5c2p/NTl2RhNEmXvMmbeemnR9BHtGqVXVvf3eijxqXdPuQLiEz6DFILnh99feejG3HsQ+
 WNMMQe8RYx32MsvBuvL+g==
UI-OutboundReport: notjunk:1;M01:P0:/Fd7IXv+hws=;JY94zw/XZuD3HQrgMrZh/QZqaga
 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
 ly8NSMIPQNMSPBEGMIgSH1sUSz/3bmgTZHLnQ==
Subject: [Buildroot] [PATCH v2 1/2] support/download/helpers: clarify
 timestamp format for mk_tar_gz
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mk_tar_gz processes the input timestamp using "date -d", so any format
parseable by "date" works. E.g. package/pkg-generic.mk uses "@0" to
set the Unix epoch.

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
Changes v2:
- patch added to clarify use of @SECONDS format in following patch

 support/download/helpers | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/support/download/helpers b/support/download/helpers
index f4102e3b06..e0e33b7da0 100755
--- a/support/download/helpers
+++ b/support/download/helpers
@@ -2,15 +2,17 @@
 #
 # $1    : input directory
 # $2    : leading component in archive
-# $3    : ISO8601 date: YYYY-MM-DDThh:mm:ssZZ
+# $3    : timestamp for the archive
 # $4    : output file
 # $5... : globs of filenames to exclude from the archive, suitable for
 #         find's -path option, and relative to the input directory $1
 #
 # Notes :
-#   - the timestamp is internally rounded to the highest entire second
-#     less than or equal to the timestamp (i.e. any sub-second fractional
-#     part is ignored)
+#   - The timestamp is internally formatted for tar and rounded to the
+#     highest entire second less than or equal to the timestamp
+#     (i.e. any sub-second fractional part is ignored). This is done
+#     using "date -d", so the timestamp can be any format "date" can
+#     parse (e.g. @SECONDS or ISO 8601).
 #   - must not be called with CWD as, or below, the input directory
 #   - some temporary files are created in CWD, and removed at the end
 #
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
