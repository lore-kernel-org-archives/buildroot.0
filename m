Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0951F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ol4XuGRD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ipnf/s66
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC74360AB3;
	Wed, 23 Dec 2026 21:50:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h5PZS7XSC9Gk; Wed, 23 Dec 2026 21:50:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0BF4560B4A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062603;
	b=VHyf/afseipYBgZTJw5K/G6SW/3E3035YbHq66LNoP4ITR8/Ndc6yT4R8u8VuQRT6Kna
	 d72O1o+ZLvffefdP4a3Rhh97infs4GxqJ1cAj+WMB4e/zLMSMAisUEa7R/e6HL7d86E0Q
	 hwUVpL+3kIoNGmueDW8e4PPCrZrVCSCfV+9KDpUVZIzEteCp3bhQhjLH3QVFnF4v3FHrw
	 kg4WdAJoIlOO1ksiEdJph1nV3r1UNKVZPwwdewyDRRWep/DkrP03OYLRBcM6DMvVD3qHg
	 4JOht/vHGVqwR49oqm6h4zhvMkaH6zA+UoP5kO3uIjy3Y9jzIxrIPcIoloLlcgpK05g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062603;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=wUSgIfkwQbrnrAB8jY8aW/s0qtElT7280lcOj+zF+S8=;
	b=jZ5KvlRyukwz2a7BKklUL1IVKo0oOy5pBIN2ntrTRaaM7ZKs0l02NW+mmFnQVWM9pJO1
	 QMEGuc9JWxT/sxLJbuhbt4V5fW0lXwHkJ7UlAYt+Ib/4r55UiJ26Sca8yxmND+awPXC6N
	 qW73HAb8hC+WrtbX2hCJ6y93ey7r/Z+NMuruT7Ai8VwXSms0R5QMDOVXFZqVtaSFPxwe+
	 cs+DzgygPHVS0JbzFiBP9ZrWN7yKYaZDkIubuOEKR0795OYUWeEyQnE9qt4IDI4U3LVWA
	 GRaU26sxEOdvlbBTtb2A+8wkm5K/JIDpyI5mirBCltgElQeXKj/lTy4+K2tPIKHFThw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="ipnf/s66";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062603;
	bh=wUSgIfkwQbrnrAB8jY8aW/s0qtElT7280lcOj+zF+S8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ol4XuGRD0DmTcBvMq/f/DPQdgMNAo2PXV1mPG9RRKN8IsMA8wrSkJY1ZRtYVkaP8f
	 CnHM/lRgCXGfLdygcOSLUt8UNk2ztqay3OmYJJiWUmm88Zrj7tMn0Hjff4yRLWgHam
	 HWmma6uMmYDv5kzbMGg0wVRv1w+Ft4z/3HplqYvDdsN2DhwW9RtRf+Q8cZ1hWqMfwa
	 0ViYx9Ru6FQDrJKxJONBgUHaVLdkijZxubl7D63va6SI8yMjJdj9jtoii92KkEZFug
	 7PljT/eE/RISvQtIhNGgeuYwcsi+ZcYblr2p/GcBXvt46grYraSg3bKs4x19HiJns1
	 QW5zHEdPGe9ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0BF4560B4A;
	Wed, 23 Dec 2026 21:50:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 27FA02F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 19E5060AAA
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id koTR8hmfCf2L for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:49:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C7C4E608B9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ipnf/s66
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C7C4E608B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:49:54 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUDXxpeQxkTaPgUDYxQkRC; Wed, 23 Dec 2026 22:49:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062592; bh=p6SezZOMt1zNmqswb8CLrXBFDw6QL7Hf7q2T7Lu/VhE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ipnf/s66aYkARSY1m92QYunBI6HSVS2mNIVWnlE334edTl5/eUWCbkvGkotQqvbsO
 7kXNcxkoaCgdsu0wjbb1uEmzJnnsInINvL/Mv/8mF2uj/HyMTs3hjZlcXRvy31JeOR
 bclo0KWXSXJXUWx4kt0BGnYmTCuob+VrSzaoWYwypci5A/v59Qm95TTc531hRi/dm7
 +bN+Jh3R65LQzr119Rfj/kwmEqtEG1hI1xW//J6c3zfGqO0XXO0CbDSYYlD7znbAp7
 UVlg1+OwNFmAkngMUwdzllxcwuiGBxyFzmPTFIHnglvU16txgNqlsFqAG9esCjWa/H
 8/AelW+5gPfUg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: kilian.zinnecker@mail.de
Cc: buildroot@buildroot.org
In-Reply-To: <20250101205435.1513140-3-kilian.zinnecker@mail.de>
References: <20250101205435.1513140-1-kilian.zinnecker@mail.de>
 <20250101205435.1513140-3-kilian.zinnecker@mail.de>
Message-ID: <179806259256.1821916.14711343462171084468@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:49:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLVMkj+8K5MA445dOrIZnTS/ViWi1PFb8nUDrRW4IjYwMID/5W9SlI4WbTWKZ2kaYEwJ1eEZf6zDBIaBuzfRxQ3fXf/hVjxJ0ThOmAB1CL39y6B6I8tC
 PRbkiLafZtm1NnLdAy5OzWyuJjZq6Xp3MS+rwyDEltFVWtzSYlZyv3n0ybsilyRyHI17YcKoGec+anNvqZK/Bh8UZqMS49pRXzZ9SqY16Wc3b1CIHEN5sRqy
 //Z3gVmMIr35YtBGVjKlmwmA2wcIXrbQDE25BZLlSSM=
Subject: Re: [Buildroot] [PATCH v6 2/2] configs/beaglev_ahead: new defconfig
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kilian,

> +BR2_TARGET_UBOOT_CUSTOM_TARBALL_LOCATION="https://github.com/revyos/thead-u-boot/archive/refs/heads/th1520.tar.gz"

This tracks the tip of th1520. Please pin the tested U-Boot revision and
add the board hash files and BR2_GLOBAL_PATCH_DIR needed to enable
BR2_DOWNLOAD_FORCE_CHECK_HASHES. utils/check-package also flags the
missing hash enforcement.

I could load beaglev_ahead_defconfig on master, but the firmware
download fails as described in my reply to 1/2. Could you include the
boot result with the pinned firmware and U-Boot revisions in v7?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
