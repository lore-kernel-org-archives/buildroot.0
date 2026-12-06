Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC11B606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 18:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NrlTgF+j
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A88FF80FA1;
	Sun,  6 Dec 2026 18:57:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8zuEb43wCiuK; Sun,  6 Dec 2026 18:57:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BACA280E46
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796583431;
	b=Q4FLoF5JaHppU6FB8nEomBb2fz2g42ynWJPYmyto98tz0v+X2Ahv5bX4U0voxjU3l0du
	 TndglOODqpovkQzwKsFqh9AbDeUzDkn5oiKq1aUkUZxJz6AImOuCorpLI7IC7iJpIHKRa
	 Hj5rHmhG4BBDpZKOctll+irw85i4ffACbYt8iNjVd8+7gayUbarVp4UIIK1Hxr311u8Sf
	 rwm815+bSFDS3k9XWjfhE32KORiKJELj1A8uZGOXZZ2w0LL2RUVora4ZftdudD4MEnQyr
	 VWEVv8xuWiLX81b3boTOuaJ99vQQ4XEmE9VnbUi4nAACkA3PH218ouhQzE9yVstmdwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583431;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=el2OnJSAoiycEroNUwICJOBj/eAEDIFT7AwyEd7iyfE=;
	b=SGT6WxTR9gIYPrU04lVm+zwmd9oZ5C/bGLafxQA8m1+DC5EzcB6ivnIk0C0Q4hnpV41L
	 Y+/RaKLzSv6TGSv0K/HODF0bMg3vaFf8UQCjWexxrwwTJmo42ty4nvDJOaqfS/uUQHhgb
	 5BPmc7JZXCWHKIiEi+O6CPBUf8D+JLbOBKwLoo/ao0e6B4ttFKjJaXBdTrEvPAAwfO7+F
	 CudFIn5fQ3Gs3y5Ngs7GWuFlx+cUw6ZnFyr4xAYp85MxID+OZh+LM896eDlD+22JW8bb9
	 /Pfc6Thm16EciEpKI6QdM5sg0DFdLLQN+pehtIILYUf+fu7RlZcOKBrgm2oa2coR6Qw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796583431;
	bh=el2OnJSAoiycEroNUwICJOBj/eAEDIFT7AwyEd7iyfE=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=NrlTgF+j2qEapQXkwbZVJtLPoGOQc7/uhEKpzv33vuSEKIyt0clWm3C92jYzjCQ9f
	 289aseRypAjF6fQntLXsE16ScEeiGjgn6AKBccnZXyqO1dMMS4kaPvyB8vo76BtYmg
	 eIJarnw9c6fPncwq6bJvLNWYCz6oGDYPjtLRf4ulYEMVGJgEfGk8aTlHsagMq6w8DL
	 tzVP3q86cEgMT3W+8n9DnSiqEttffTAWzJKs2d6gbepAMHY0Phzl98lt2OMWsepihC
	 tuiV8rVEIMVoOIZuZdmnvtRHxx0J6n/Kbh3VV9fF9wsHypdlKQCAy9VCMl3PPFWFOL
	 oa5MCAHxyvIIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BACA280E46;
	Sun,  6 Dec 2026 18:57:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A6DED31F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:57:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8DA23406A4
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:57:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ykfntt2IfFll for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 18:57:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0B9A4406A2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0B9A4406A2
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:57:08 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796583426; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:a+1lX9m4RMeFkYemXzThRiz6WJ4B
 lMihuWJ6DqajhjcfJtruYfsxJCGQenPEj2TZMV77U749GVLy1/GAl+GgJZTpcMlfaza/SSYi7ES
 0lgs4A7x8U3VllNf6CrwB1HFRLkgE8R8cwRZyN6Q8RvUbr3B6dURZLarNnb2aHPif1NaHetQqPD
 5KWQUK5jrb4LMOjbbomxeZC318UdV7zjtINrCi360B5CICG2UZZU+q3vcgYZGHolMtm7eOywIzN
 pUmxyHyc58lLKPDjFieV9y6Z7GO6kVWzV5B9v98DuqKr08oqJHyrqp/yWNw+uE/l5aqObDYqWAE
 KXSN8Yek7oDVVg==;
Message-Instance: m=1; h=sha256: +TK/oi8JTuWgNOmZ9ATFMQSQbBX9hVQG1+oFtHfTWdo=:
 Hs7R1KK+f+JLmse6ovsvQrHcUV+ngmT0ho2zj5tGw2I=, sha512:
 42mgfLP/RUwXorgHS4TCTCIQahjjyV0MELR6QgUaat05GthBD+WjtzItq5edHluScPqTlbv8c7kye8PDlV+SzQ==:
 9f13pRxNozdHNg6jRIPm5yCqhKG3bmg74G1sy7XlMCg6PC6E2oQXagxTmo7qr5q0Xie5r70nAvBKw1ZcLaPgFw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N6KYb-1yXI8h04nB-012I4P; Sun, 06
 Dec 2026 19:57:06 +0100
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 19:57:04 +0100
Message-ID: <20261206185704.369867-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:oABbVjuaE4n/89HC3YgCslAn8GPawhDFHUA2ddnyAaACe488wSO
 F9tJ4OnjoQg6WY1dDDRFv4pPIqGL+D2e0lQZGNaWrzKJCXg+ga6NeecPx1q9hoGLjiH8hO/
 U7xLa1AJPOgD/1eiOaIMSDP0vZ5Ynsp5q6W7G9rGLJUz7NQ/VMo1cg0b8liUsIY0c1Gk6Sv
 3o09nWXoy2EB7Zze9CSNg==
UI-OutboundReport: notjunk:1;M01:P0:6+3ufcez0X0=;Ur2rHUgcn7QR/SNL8P8DEOevdmf
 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
 eRFEryol56MmZIHfgUWGZg0fUgEkkv9Wt
Subject: [Buildroot] [PATCH v1] package/kmod: bump version to 34.4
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 34.4 (for details see [1])

[1] https://lore.kernel.org/lkml/awRZShT204Vh-HY3@rpl

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/kmod/kmod.hash | 2 +-
 package/kmod/kmod.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kmod/kmod.hash b/package/kmod/kmod.hash
index c021efc1c7..6ceb80660d 100644
--- a/package/kmod/kmod.hash
+++ b/package/kmod/kmod.hash
@@ -1,5 +1,5 @@
 # From https://www.kernel.org/pub/linux/utils/kernel/kmod/sha256sums.asc
-sha256  985554de49c21a58abd68c6cda2251384e1e5bb08b3b14c7f02b51f4c90c2958  kmod-34.3.tar.xz
+sha256  4c7942dda4793d08f975270322db582c9701438afd4d76ed9e6e7cf4094cb967  kmod-34.4.tar.xz
 
 # Locally calculated
 sha256  6095e9ffa777dd22839f7801aa845b31c9ed07f3d6bf8a26dc5d2dec8ccc0ef3  libkmod/COPYING
diff --git a/package/kmod/kmod.mk b/package/kmod/kmod.mk
index a42b6daada..276261f406 100644
--- a/package/kmod/kmod.mk
+++ b/package/kmod/kmod.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KMOD_VERSION = 34.3
+KMOD_VERSION = 34.4
 KMOD_SOURCE = kmod-$(KMOD_VERSION).tar.xz
 KMOD_SITE = $(BR2_KERNEL_MIRROR)/linux/utils/kernel/kmod
 KMOD_INSTALL_STAGING = YES
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
