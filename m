Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19304606A699
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LZIAz1Af;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLNYzucl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E73B6608FC;
	Tue,  1 Dec 2026 14:29:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BEgZ8E6NyTMS; Tue,  1 Dec 2026 14:29:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A01F6608EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135367;
	b=btilxGfNN9fZfoMrvxfISXEOMLYHUVPr1lhJDS9jBBf8nZayGeg5/29WRr7vyu4wGNR/
	 EfMbo/H89mU/1Y/ml8J6ARuIPLoon1ftB13m+pTWCBp9Xb9tVOu8y4/YxHxWDczCgAe31
	 sPznKUjY1N0ugZ5Nqk8Qj0AHxgNhnXVwFe7IHOaS/19mGMfxpbfz8tW8iRgeGVfFOK0Cj
	 a6QSESyf9UPDX12YHQW1UsjSy5zetpvFcqKOq2A0iw4VK+9+o4ttXMHrmyrbFD6c7y9Br
	 nVHSKVmMp7/lGfdXKZ/NIL7o4le0gs6ZIlm7Np4sbl5uLC+0hegTe0oEPcuxReBpfhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135367;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8sso0XTgGuJ/hug1T55gMOZPe095QddHHkpLoalL4NY=;
	b=XqWUXLd7domlTmpaUHdRO0qwIEb0kJeFffRmIugadt3WFptWzGvm3asu5N1BgJzQOZbD
	 yyS22y/sfkeF317jMluNMcgRqYOfVLaNEVJUfY5Y6xIuwXnyIAjRvmitWa4Qposh8NEGZ
	 40oceb9wqYSe5o5Z8eLWZeK99xTS92s/iY6zz3cs9TibtqZdpSfW5Krj0iXhYeX3EtN/e
	 EHE9CXgEif/Pky+Z7ODcp0A3qf1fMhBp6wWOJmXRcg5Y1RKZR7Hu8arbqqAitYoBUnbC/
	 jaSwqh1ZmpHoSnaRmEtEktIzs84r7fNTIo2nZJJcFRhhs3jrfJiZPZx33kjqAnTDm1Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796135367;
	bh=8sso0XTgGuJ/hug1T55gMOZPe095QddHHkpLoalL4NY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=LZIAz1Afme4iGVewjnaQxR+LWoG2uXuSIpj089/vO+YSi8TRU3gLo+bj0JiNIEuW9
	 k7FhtKnkJFDDf7zIjAAi1XEF/Er76beiwxBceCMAkBrqmRDRz0/974DNb7bLhCfX2l
	 knvxz7a5a9X67laOlGTb/xZzFVlVmGO+59TaIeHyR8aJj1h62M7wbt3WbyHyKGLB8u
	 KNpenV9RcVrKhkQsWBr0igyY53I7rLZZ12di0LweJ5xd+2h7uFL4Bg9bHPJYjX3xFP
	 IVlFoqoBrU82ILtu1fBUQBB7b26Vs3t5s402Bpe23JqMucmmprqO6tWZeE93ngbNVN
	 9pm5S64PG3Xhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A01F6608EB;
	Tue,  1 Dec 2026 14:29:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D136373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4AE8740211
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kw-7OR9SDPrQ for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:29:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3FC9E40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::235; helo=mail-lj1-x235.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=JLNYzucl
Received: from mail-lj1-x235.google.com (mail-lj1-x235.google.com
 [IPv6:2a00:1450:4864:20::235])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3FC9E40079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:24 +0000 (UTC)
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-3ad0102edd4so105631691fa.1
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796135362; x=1796740162; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bQBK9Z6PXWq3+WGjJnsJwwVhAe85mROafgSjeYngfu8=;
 b=JLNYzuclXKas8wpL2Zq5rRJLDGqjmiyGSYHJ7JZuPGRzZ1G3cBS9AMjfWBkNWbcdBx
 NfFJR4GcKCJYTnei/xM/caGwX4peF7RPHCiL8M0wJdgTgzJdWgHcKBtnff7l8mMW2nMx
 AFA3gsgU9bgeD9+i/CdSkAbPpBg0Pd40JFZ2/kn3zxcq9+uB/DcXyecgWeEj67Cymvb/
 IgVCYcwGxNg4C6O3KCRkEYU045dnQGnocTzPna/Y+bsbze9h2bJSsRWcmPzAqtb+42xO
 haNNwirBfENnPtM44RAEEtlaaxxdSAXwNSC8BWgumq0+dqfxseX8/8lNJTJ7Tjz86L/u
 MnnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135362; x=1796740162;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bQBK9Z6PXWq3+WGjJnsJwwVhAe85mROafgSjeYngfu8=;
 b=KHlgR4+jxLf2eb3e9nfC2eAf5nllbZ/JyAaBOro2Ec1SadHU1OoRqizKfNrT1rU3hS
 lP/apYpUb88WR047AysQkt+pKmMVi/v3QFezLHtFjmI3idzuswUTk06Hill12VSIHHeE
 RMNC5dF8UBtxFrZnpW00fBfLsplD6aBDnSzl4Y//I9Xxx44J1PpwcYcfI0zZ1zLG51kQ
 mFehyyouUNcz3HV8h5NjjQlI4/YBt0cDa112+PgoXGK/fXzSuKtC95bNnayeKWPk9ucS
 ctMmVE1z7tJZBgNz0jgF2Z6WePc9/VZdNE7UUpJVjT7jtLY21+ZgT47pifCbt55+hjmT
 at9A==
X-Gm-Message-State: APuU4Z/64ZSIfpZ7P9Z8GOlN6nsKGrBdzuUZK0YQ7nRyOGBA54s1xGsR
 CNJOEliZ30YS17HU7AcQxEWUjlRwxCJ2uIT7qWqiselXO3ANUg7mn8eCMwkFTg==
X-Gm-Gg: AZFdTZeehdqsEGqAs8sg2poMmhGdFFds4Ne1BLTKbvNfwIAsayDwyCGnQWeF8XZKFCY
 75Y39lB2s1xLPP0Vn5Kz9kSC4LLr1JKtC0azK/uJE2qTAYodPAUQyRAeCQpo2M0+KEcWej+kI8G
 tr5u9uTELydWubOZRzshpOVyjxgI4U8+eJOUq1Q9YQYPQe4tEUUbBc3Xj55mDMaiX6vSJZxZxhk
 KXbuvRGSTIaDhWJvkJ7p9cBmSiAD6BQFxtxjELSQv3A1LZ/EIbuBaWIjBzXa4fzGtAKVK+i0N5w
 wXLgN2QXSdX4+KpET9as3T5MOJjuk15DWXuy3eIOclmtvbgW/hIBbhIFUTKZAsCZpPiVMiwz6Uf
 fsPx8lSfEueLlCKn0r4uwTG4tVllpJToIX+Wp5GqsJWJYNpIu9qiqnQiP3nPBrCpTGRapaThrsQ
 DZQiIp+Ezh8dW6wxGYu+qcZsVsGMa0cqyWT3Vd4RqVCzxk1whYznvhOhn30KhvMP4+4QzFP/kOE
 Bx+rFCVONB8T5CVdzKcqK1bFeA0visZwvyp/oRScpVQP6imQL7GTlySFR5hJhajfD9Rf/UA+lgf
 MVxrmYbFxV6d7jPZHnONCehxQWEyfLpiVMunk8IxEJG4E5adVY3MEeQWV3bFgj6bVLKHKmhH5kD
 f/5EAoGbTmIGWPtvA/D+uQW1FEH29ENzd1dlaBn4Ymmt2BVtXoh1mmeeSlT7fsbh6AQuq/hFoWT
 ogPzJ2ggylO+mT5oZ25d6DFODv0vfPPCQ2r9eshtPxFnrISN1Tl2UT7VZrqBhNinpCeFQ4
X-Received: by 2002:a05:6512:3d8a:b0:5bf:d9bf:6605 with SMTP id
 2adb3069b0e04-5c1bc84f214mr12135462e87.61.1796135362313; 
 Tue, 01 Dec 2026 06:29:22 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd07b242sm8858630e87.79.2026.12.01.06.29.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:29:21 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:29:03 +0100
Message-ID: <20261201142915.577012-3-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201142915.577012-1-roykollensvendsen@gmail.com>
References: <20261201142915.577012-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 2/7] package/qt6/qt6multimedia: select
 qt6base-concurrent
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Baxiche Su <baxiche@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qt6multimedia links Qt::Concurrent unconditionally since at least 6.11.1,
but BR2_PACKAGE_QT6BASE_CONCURRENT was only selected by the FFMPEG
sub-option. A configuration with qt6multimedia enabled and qt6base built
without the concurrent module fails at configure time with:

  get_target_property() called with non-existent target "Qt6::Concurrent"

Move the select to the top-level qt6multimedia option.

Fixes: 553c55e9bd3cfa05cb84fa4cdfc5d25d51c3486b ("package/qt6/qt6multimedia: new package")

Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>

---
Changes v2 -> v3:
  - add a Fixes: tag pointing to the introducing commit (suggested by Thomas Petazzoni)
---
 package/qt6/qt6multimedia/Config.in | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/qt6/qt6multimedia/Config.in b/package/qt6/qt6multimedia/Config.in
index 8cdd95f3e8..721152580f 100644
--- a/package/qt6/qt6multimedia/Config.in
+++ b/package/qt6/qt6multimedia/Config.in
@@ -2,6 +2,8 @@ config BR2_PACKAGE_QT6MULTIMEDIA
 	bool "qt6multimedia"
 	select BR2_PACKAGE_QT6BASE_GUI
 	select BR2_PACKAGE_QT6BASE_NETWORK
+	# qt6-multimedia links Qt::Concurrent unconditionally
+	select BR2_PACKAGE_QT6BASE_CONCURRENT
 	select BR2_PACKAGE_QT6SHADERTOOLS
 	help
 	  This package provides Qt6 Multimedia:
@@ -41,10 +43,9 @@ config BR2_PACKAGE_QT6MULTIMEDIA_FFMPEG
 	# V4L2_PIX_FMT_BGRA32
 	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_2
 	# qt6-multimedia ffmpeg plugin needs
-	# qt6base-concurrent, PulseAudio and ffmpeg-swcale.
+	# PulseAudio and ffmpeg-swcale.
 	select BR2_PACKAGE_FFMPEG
 	select BR2_PACKAGE_FFMPEG_SWSCALE
-	select BR2_PACKAGE_QT6BASE_CONCURRENT
 	select BR2_PACKAGE_QT6MULTIMEDIA_PULSEAUDIO
 	# libxext/libxrandr are needed for ffmpeg plugin to build with
 	# X11 support:
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
