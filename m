Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B917606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 18:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BLZR12dQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 35015405B6;
	Sun,  6 Dec 2026 18:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ShYWvTRXmLeT; Sun,  6 Dec 2026 18:54:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5A3E2405C9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796583281;
	b=lun5wr0QGpAONwbAFNT1TFY6zTRYBSlwyxtqmTqRhqZbUgW+ypxqsbGVSpGsmZZ/kz1G
	 ga/Q8+vEJEZV/Zcn/JI2vpixH5QhOCfeXkNa/N58z9VJG/43NsuW/W63K20RtPkclD0wz
	 s0gZ5+6tB3oA3y8evYswR6LyO5/xH8SyQcZfN3sKd0ukSv7qrbANxK6pULJvAAKAR7dga
	 HAf9NRvxiINw8+9Q2R0cSNyi45ZXt/g7nmR5e+gjPwujgEK+oBVC8au3rR19vB3AuTeG2
	 712GTO35U+wzqUwo9pctrPYoRS195zAkAGhNwhTVISPOgXqq4B8bHCLnOE2I7NaYT4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583281;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lg+88WusRs90RKKyvXpiXbckRE7Y4a4WNFvAWCi0YTU=;
	b=Ni5sboLMBhpVDViqhbLlc/GFB2mSdq3S3xZvMVsPyCvC7uO5ciXQ+HFbz4BUVicUWkpV
	 oumu5iywSIg+8WNjAznjyG6cA0uXXRmqXbtYKpRpwOKwzim6Sw6kOlX2Dhqa+Sy6S3Ntg
	 r95DSycMClt48aTiyFCPziHQNuEUnsUAU4IfSmofInrR6HJ3jNrjOukJ21Ict2ODb9fO0
	 6VkF2gGTMa2s7J3nU4eVFLZE4PuONK6hBN+JEIWueJkyUJDYaopxRyCaQb+DO5CaWT+Nu
	 vfs2JxbNMPzry/PejiV+YunDPEC0aHiI6qQ6/VIkztg4+8nyVPI7CIH6QO5Z3AwPDAQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796583281;
	bh=lg+88WusRs90RKKyvXpiXbckRE7Y4a4WNFvAWCi0YTU=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=BLZR12dQuEXwCOlD+Zyu3mGUlBKvikWOnROv01HlNBwMOzfNervKyw/jU2oByHiB6
	 ++FY4UkxYhq3hZ0pjeWlIHl0v6Zq16XgW9Xk7/xvqXYNYdaYygKzhAptHVXT8Zw+GE
	 v8bZ34/Qmq2fVSh5Y4BvO5fOsH4o9OeA8fwvi4hKtbOI371qg9tvCX2KdH1pXhhWsF
	 7Y++hL3de2EVhWV07GaOK2eV8OwMQQsWduOKY1Rx8NUx/jSFcieq1/3Tovvr71JzUl
	 iroF9hLYqefFMaazDvJNkTpGjPOBa0/6IlU+znjtul36Dw6o9xEwT91NRyi8xZxEuu
	 RYju845TZodlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A3E2405C9;
	Sun,  6 Dec 2026 18:54:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8980C31F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:54:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7025E80E2B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:54:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UXbOlKC1UZnL for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 18:54:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2117880E19
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2117880E19
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:54:38 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796583276; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:cCVani3bWslOxz5ti8LsG/doK+Wb
 mG9M9Z9RnZG+P1s7wK5O4NE7QCtp7VeVeTcbJKHA6oXtWUcQOrSeiR16tQdYgRBk7yAOK3o98ry
 JJqkx3t6QnoD1fd2HtCOzHRcL6p34+2ziFqwNDZZNSWm1WLodlh/W5kQmIKzAiGoHCFpIlvTUwg
 gCXWq4ApIUEbDjRA5sxcGZ2tzyDNqPdw7VsoK9gX8nA6c+Fscmw508oQV/Ccq1T7c/mMJ5yOwcW
 u5wdPKSaI+rq103SoS0WfcPJLVUY0Bi3YO4ScVuveixeLFeX7NH94o2AKXgsNaTPHuR1YZ9GkK0
 i+/r2BLz8hEYcg==;
Message-Instance: m=1; h=sha256: TnCOH9hDaQnXli+R9zfZN2C25U4G4h918rI53BPbsn4=:
 XpM4uSXjp3JyksSMforOuqJV2WQA1xk8k2iXD/B9vMg=, sha512:
 hvEO4fnmWIttBQ1cx4uhK/sDM/enMWL/SdP/WY+Xy1d2/kcXABU2K++4y8EbyDis/YbLjNKtYw+x8exuXHuULg==:
 g04OJ/5w9Jp3dp/QOAac74Zo2RW3bSaeXOAP5Fzcrgx6liA0R++eL99+D3/xrb2/jUzUG0xko5uoyXJeyvVQxw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MfpSb-1y6sB30pBZ-00brCj; Sun, 06
 Dec 2026 19:54:36 +0100
To: buildroot@buildroot.org
Cc: Peter Seiderer <ps.report@gmx.net>
Date: Sun,  6 Dec 2026 19:54:34 +0100
Message-ID: <20261206185434.367808-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:hTu3zLnzLYUhr0RqzN4JO3OAnd0ML+d2furpBYlQMukpUsmmxQj
 0UusCLfcoGpiaS7evfjVQhiaJXpUegOJPI3rzJN/hyIKqaad1AnpWTsCNBclfpVv3l3nBuY
 lXgWw6oaWhQ9Z/Gnd2sOoG5h8yhCjaWylzoo1gA0qAz1m2VSheZ8vCCVLf/DOi7YchbKQzk
 m8T3evl0VM8uKK3LOyq+A==
UI-OutboundReport: notjunk:1;M01:P0:HOqCh2RcQKo=;8s3ejsZCmynqjofwnIwY7uEIejv
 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
Subject: [Buildroot] [PATCH v1] package/xz: security bump version to 5.8.5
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 5.8.5 (for details see [1], [2])

[1] https://github.com/tukaani-project/xz/releases/tag/v5.8.5
[2] https://openwall.com/lists/oss-security/2026/12/05/1

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/xz/xz.hash | 4 ++--
 package/xz/xz.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/xz/xz.hash b/package/xz/xz.hash
index 270ac748db..652f1f6808 100644
--- a/package/xz/xz.hash
+++ b/package/xz/xz.hash
@@ -1,5 +1,5 @@
-# From https://github.com/tukaani-project/xz/releases/tag/v5.8.4
-sha256  3340ae48f88665abc78d71dc43446fb3f7e70b48fd59844ac0e14958cef6e00b  xz-5.8.4.tar.bz2
+# From https://github.com/tukaani-project/xz/releases/tag/v5.8.5
+sha256  68510a9bfaf7ab6b76d2020dcbe1500d8d242b2f5fcb1402e18d31e3b8b58273  xz-5.8.5.tar.bz2
 
 # Hash for license files
 sha256  616a3ad264ce29b8f1cb97e53037b139d406899ca8d1f799651e17bfa09830b8  COPYING
diff --git a/package/xz/xz.mk b/package/xz/xz.mk
index c3232966ee..ab6f01353d 100644
--- a/package/xz/xz.mk
+++ b/package/xz/xz.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-XZ_VERSION = 5.8.4
+XZ_VERSION = 5.8.5
 XZ_SOURCE = xz-$(XZ_VERSION).tar.bz2
 XZ_SITE = https://github.com/tukaani-project/xz/releases/download/v$(XZ_VERSION)
 XZ_INSTALL_STAGING = YES
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
