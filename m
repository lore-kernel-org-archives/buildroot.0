Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35027606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 21:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Nm8PWqIC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=hBnYf3gH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 13C9F8204F;
	Thu, 10 Dec 2026 21:23:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LbHS6fNzCOGd; Thu, 10 Dec 2026 21:23:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A9BAA81ECA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796937833;
	b=hwIaEg+OtEif74yzowyLKp+gLBOjNf5rPH5ANLaKyceXzDGcLy5IjLUuDWyx+S25ad43
	 yCweUV67aOGBZy9IgCwQ3wOpBM43wumobBpyaTaXdcFjrdJOsXXboqrM5TKSY4HrtBYmk
	 nD/YxiWK81K/zDssQlG3lexV2WgNoFPGA2jqR649+gUGaly22luITjbRkgJ9dChFLwpHd
	 CbUDdPEfHlLbfL8+k3VYwVv3WfUNImDtaRtg8g5Lnf3zNf19wAiJm9csUJnFviLBG36kf
	 Lb5yjZBfj9SErj+SJdlCZcaJNHiOKzfidoJrUiUORazrOvjmPM9dQjP0qHpVsvXxT3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796937833;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=DBtlOdaXHPy/2sUKwEKNfMy6XGTdwxBCw5cgzhhMc3o=;
	b=mL9PzczOIRZARia+yu1is6jo4zfYP+gKV4y/5PyDiv8osHtqokh4IZPGdzG181+ADpIr
	 FNjgukkP3uqbNz3scIUPldwxwoXYjJHOfeRpNO898K2HnXBpG/iuOJ6MEtM/tmmedFiWY
	 gcJ7RvvfgAl+rMC5h5SOnvgSjwW//TjgaxODvcPEUQ3WACMW0fJFwKN5GPvZMYTeB2Fhc
	 OkxesbkurzWkGpgoME/lvWjzZZZaBWyVo+h+ENMwfBNOCGebwuG1p1cJaG5oO9cpcaLIk
	 YFUqiMYk88OE3MyiD6uh3eszYKXegHc4eHxbE8PQHI6RoT7cVMjIQtoPvZ6JXoe5hsA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796937833;
	bh=DBtlOdaXHPy/2sUKwEKNfMy6XGTdwxBCw5cgzhhMc3o=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nm8PWqICw4gvRYu6zLmVj5g6LZciO8Wi99ZeIOF9bOW6N/CFn5m2rnn7vtm6b6EeN
	 eqzN3EvBVzPg/Pawxgi/676mAXPx/13/uCsmjsMt0LU4XsXIEuS1mJpdJdKOxGusTB
	 7oli6FzosLAaLkPhpObw3wXGzk26SHA9mDAyz/GU+XpaN3zj+JICbnTxHULKjWUOA0
	 aMD7aLVHITKItCaYFRMm+dBHUe8NdSes2NT0Zp+Mz+Uy/bl/M/6QvbcdKPLu3ZYEIj
	 nIog7EvLKLNIphqnFb4xHFxksrDx1hUJazRPF8hWONemmaviomO6m2SSQh8uvRx4zX
	 iW88pKYFUl9DQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A9BAA81ECA;
	Thu, 10 Dec 2026 21:23:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 720FD364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:23:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 57F9C40C8C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:23:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pSwaQyPmhx2E for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 21:23:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0069D40C87
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=hBnYf3gH
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0069D40C87
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796937815;
 bh=TfmRrjG70gQU4A3CvujbmtYUqBs8Gp08ddFe4j0dEl0=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=hBnYf3gHhY3b202e9i12FAkBQN8tzctgZiuIU5Ib1lJG7SbQA19jY37Uil8QxsJhB
 hzkmyR3pSK5y/myrivMOAGz9pVfoTKxVXuRVf5f1lBch7dy9ZCsv7hyFt7b84uxwuN
 CeKb8kktItbf5RWtNv0ci/tmGkQwXKkEKRxua/SDjmmy9OX0PVm9qbZ8UK8LrAgvwt
 qwhQm6FKh6rKSsqpxQohJeBfv1bJEYXmT/NfLROtecamCHbVptQffT1e3ohfOPuhtW
 ZtxAnCTjsJmm3tLTuSk7GmQ9cOXrZKPiXCjYNW1U+IDH7YSmpffI/Cfl9Xyt2FZSdW
 XBSBRn4jnAxmQ==
X-KAS-Sym: v3:f51bdf72230551df:fdEC+H4Lsu1cQdaCAqLVnzxHL4qJelphsy/seghxYTA4G
 PpZn7Krd0BbbV+2d+WswdltMJ++HYbPvV+S1ugu9iw0L+WFX1JegdLuUp/OiiCI935Fcc+TX9D0
 YTqTCZvI7u5w45UXAX5MAGx/V+r/mWlTlpzl68NN+Y1pXWpKOPRggfOdhx0mpgLEnd2IajUQThy
 +lpZPXmsvlGrj38+4TELmN59wWkeBBklOviMpWX9GJm3rEmghbKtNrxaNV1uH2yD7FitwbZbZNI
 dD9EWH88EqApmH9TN13O/4Y+HRrGkwU6u2sQ5aDwrIBU5evcYIj77Fs5ZH6bvXuOvo5Vnsyw==:
 bbAB9nduwefPzh1z+0qlFiGbUj9qAI0/9JKV4Ou44JEuWl5wWdnpXAQ993FI1ONg8VLxpPCv+Ns
 BuTt3atlKbt3soGyTJavfP5lz9jCLtDf0MweDtdPVVmQU4IxQT915q+y1fBcenxo3iUtlKV81nz
 49yQ2yfrtTq/oQ4n6qQyJdCR6kC+4sOZpr2fBjUmfKcrG6WGw2AElWlXB4GnADkxhxGXBYI9lYG
 09KmoGJeLswq1haoCcqL7aJLhXm/4yHm81yGX7px/GjfSb6Wsbzosa/zzTBeJnsm67W8ao5QW18
 ldaRpTwRvoUbFMPHE4+79HvM1h8zXaWnOXGMvYff3VvhDTYs2C3H83ffHA70wGH/7y3jevNA38c
 JjR3xXuniDPzdwuEQ0QZbQ0lMUxNn54FZVGTGYcrLgWCXpzMTe6tEi+G2TuUtFVVV1OFcOyjEPm
 L3bMuVF0MtPUSQDjFMzCJrjDrW0cePmOKVrp81NR82RgzXS+BMnnxti9MHawycEn/S9OJ2k0afO
 L7MnUsNcyg5m3y+BYYgIl4RsJP30/NeaWI0eO8YLx5+zIxwGGtj2TAlbgyjQ2IXsR3OlCqek9eE
 hqr3kQ==
Received: from fli4l.lan.fli4l (p5b3a086d.dip0.t-ipconnect.de [91.58.8.109])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 65170A4C5B06
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:23:35 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:43912)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xblbz-000000002MN-0YhB
 for buildroot@buildroot.org; Thu, 10 Dec 2026 22:23:35 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 22:23:34 +0100
Message-ID: <20261210212335.3704708-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210212335.3704708-1-bernd@kuhls.net>
References: <20261210212335.3704708-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 2/3] package/kodi-peripheral-joystick: bump
 version to 22.1.1-Piers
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,TVD_SPACE_RATIO,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/xbmc/peripheral.joystick/releases/tag/22.1.1-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-peripheral-joystick/kodi-peripheral-joystick.hash | 2 +-
 package/kodi-peripheral-joystick/kodi-peripheral-joystick.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-peripheral-joystick/kodi-peripheral-joystick.hash b/package/kodi-peripheral-joystick/kodi-peripheral-joystick.hash
index 867684d133..badba1200a 100644
--- a/package/kodi-peripheral-joystick/kodi-peripheral-joystick.hash
+++ b/package/kodi-peripheral-joystick/kodi-peripheral-joystick.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  1e9a17b4fa4e5e5f1301b414140f31e256440c126577e4538cea3dfb0bb09997  kodi-peripheral-joystick-22.1.0-Piers.tar.gz
+sha256  0e00893beba6b7369b54bea3253bd85f9a000451d56a0ab4f97a49ca21b6a07e  kodi-peripheral-joystick-22.1.1-Piers.tar.gz
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-peripheral-joystick/kodi-peripheral-joystick.mk b/package/kodi-peripheral-joystick/kodi-peripheral-joystick.mk
index 86f53ce32a..7bb4d29399 100644
--- a/package/kodi-peripheral-joystick/kodi-peripheral-joystick.mk
+++ b/package/kodi-peripheral-joystick/kodi-peripheral-joystick.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PERIPHERAL_JOYSTICK_VERSION = 22.1.0-Piers
+KODI_PERIPHERAL_JOYSTICK_VERSION = 22.1.1-Piers
 KODI_PERIPHERAL_JOYSTICK_SITE = $(call github,xbmc,peripheral.joystick,$(KODI_PERIPHERAL_JOYSTICK_VERSION))
 KODI_PERIPHERAL_JOYSTICK_LICENSE = GPL-2.0+
 KODI_PERIPHERAL_JOYSTICK_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
