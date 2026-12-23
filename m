Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E2B606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 18:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qwBqG58B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUNcL00u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 644A040B7C;
	Wed, 23 Dec 2026 18:20:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6miEUu0VlZxd; Wed, 23 Dec 2026 18:20:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 71CCE40B8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798050008;
	b=f0JYusm3u3krzgHZSs0ksvI/85SieSONnf9TVqAwLTmE1ygmjvh+NeJu9Ds+WpNIXnwu
	 GLktVhEV1ZNXoARYpHcgqNuw/U9DB5GWSj3SVn2y0O/R3xqHtPLA/3b7gV8o67If+Mrxc
	 smwLrjDXaCkyhTDOIlZAGDsf8K8yfMPmxEt1+GSYSZKNfTc33wuNxQ9/qvcEOFesU3QOP
	 g9VGuLuvyPVRTPLA9OCD3YG7davp2c9jLuOfxvqlcNYiG+RV8VGR5g0d97n3tJvJVr/qT
	 kpOUFXQ+JEMeONVfF0NkJ1Gy5swh0pcCWAX0tyzHUY5yD+6BuOYV5LuayPTVpeNIyCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798050008;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fXjWkdWEfNe7I+QyTvOj1YDGG/wanS2TOVN4xnLV/+E=;
	b=Jupq3ZE1BbrDycp4xmo68vgvwylrbH/xqev2PGIZasWcw7MrsWCL7XPFgC5d/LAcS9GP
	 XAkuse67AJWc+CyaLPSHiQn0sFqam8RjrF1biNFznPvoYPYSAYkRDdlVzRnt+hXtnzRy+
	 IbYKo1dlT4YBfKhSfnomAF5gxv3POn8Ti06eKjlBlzfChYoTb+sH4eOstZj+w42kqGwvn
	 uVn0tnrsfUuoDdFfMZHK59mDilKexEtIroLXPO+VS4t4UPFXCkHqxbIzs+fHyN89JwHsF
	 5x045q1gskfw4jxpf/Svfxov3rqOoetLiik2Hx6KDgsGDpdkx96hNBxfqf5QPYL3ynw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798050008;
	bh=fXjWkdWEfNe7I+QyTvOj1YDGG/wanS2TOVN4xnLV/+E=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=qwBqG58BMb2rFn5y5BmLnpaDHKI5Je3K6EDwkdiiHdvTmV3s5j6ERZo/T+0JeI9h9
	 mAy/Ixf1gBLnWsizbuMyTbfYEZslKCH9eM/u9D90iRFvDUY0r+gE4CJt57ntuKh4N3
	 fn6T1NOc1AKNgl7K2ei9roUNT6vTB5g6nMjoFa64fFSh6/V35uUVXKzp1PfvrFsiuB
	 xzNuzYuToDNQZP9bT5XH2ybpBLj0FiTJk5n2OR3OGun9f41mYOk0vjDSI8AaUfWW0x
	 43AbQZsVCN9xl229scDVf8r7kOP4xWUP84fr7RQ+MrA19ymIckPd2gVbV/J/AYL+H/
	 010B0VtSSmjvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71CCE40B8F;
	Wed, 23 Dec 2026 18:20:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D1C52A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:20:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 329BE810CC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:20:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hKy8cbx6ooF2 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 18:20:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0E5B981086
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22b; helo=mail-lj1-x22b.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=vUNcL00u
Received: from mail-lj1-x22b.google.com (mail-lj1-x22b.google.com
 [IPv6:2a00:1450:4864:20::22b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0E5B981086
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:20:05 +0000 (UTC)
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-3c33e7716b3so10996311fa.1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798050003; x=1798654803; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gqmyGK/Vgpps/fuE/+OjNyzrEHzxm9/oVzEP6wbyg3s=;
 b=vUNcL00ujfEorEum1Ij09znQXiEm7WoJ64NVtSjy6TNgDusVehHDt5VaRPYBOc2DL3
 owmya892M6xbSzDaLMo8VrXskc/LOYRsV2AVd/u1iObr69plYzLVHnagpPV+UZFP7m2J
 YuyshpFqJmK7I92+zRa5Ef9mAYspFVlJZXNzGD31Ax/7XN6B8DMW/0LbVwp/0Gvf0yxD
 wmizH3G1cXnOS9hYBn7+r8s0blR/lp4dGhjbGgZ+yoEfQomWSObrEvBsZ7Dqd/6rZWpo
 UqDQXxg7rk8IAlo7o9Pd+OsueiBlxo5V4FeWQpC6nQO/EcCLB0dvAqeZ1B09ivLC4F/k
 BBng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798050003; x=1798654803;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gqmyGK/Vgpps/fuE/+OjNyzrEHzxm9/oVzEP6wbyg3s=;
 b=e98+sKokLyyRkQUSQ2LrsMAqVsPsd2TU5vSUHdnwqOjjhgCBP7dElJkNgu9cegeAEs
 HLgor6N1rtKQAhwlgewgZz6CbHK0eAY+yHiU48IOZgT1aoPRTXsyafBYXDt6Lt00iGzc
 uaBpdJzHnE8vT8jAjd0lzROKsYX4NKQLAjqHzV7uIifR07wu2YhgVEFPEUWnPp809RsE
 ydTTF/xahMkbHh1i9XMJ22n0Mdd+COGspRSIhcx9UsKXGtiiAHjUsgMFqY4bklceZj4V
 2pU48FnL9KrkhlJ6TlA2Mp8OSUy875rOO5ITXu95+jOv0rB8ccncy9mmKRo13WIuX5N+
 q5jA==
X-Gm-Message-State: AB4q+uFFPNggGQIq/z61ZpOpTKzgqYD0PK1xg0hS+VRU5gJ4E49MzudO
 ADHu56z2sZowKyvRdszpXS9T9J7fozMw6G4cFdbSEFqbh3+GLxO+2BSjTAQ/p6kE
X-Gm-Gg: AZFdTZdk0PFzj5D2qopWAxSM3dlkVgGilweG5327VYzsdJKVPjl9R1cwbdw0Zd3klv8
 ChcbhZRwwIGVOpRzjUvnyo/T5BkNfyKiNV0Oo6gGMVkIkt0cb0NGr9vA5O7Yh7NvvH+T2S5YWvE
 DkupzChGVqRqVr2uw1y98wFbwBcH0uDaB/zv5jkhzdxs/2J0JFvenp5Zj3/LJlKukK5UTY2TfsU
 LbeANm7VYF7ELxFGAhkqyZEtf3knuMMe1D/y1cUcn4CBNV+S1PeMjhPw0aLhKggdOgROLUgXzFx
 GolF50imQAAHUROupBlMOE2ywyZiCw0qkYiORYGH0zGpveLt7GggFtX7tdbUCRrbw+0fIW2YqlJ
 hQLNqFhfQKUVcitHRmuWwYetP38/J/QErJn+h/7FNvbhNSQTc3zqang3ppp/O9qaiBSkrfWp0+7
 SxcTF+fwkAhZ+9buZhalT6Bj+CmASIeujCbrCgDmQD0X/Qz4PHYiO9H+YXaEJZIdOZYCzTwvcnt
 DiqSn6AjelO7bN9H0iLUI8JrnGzZ+0kDNbPvoHFlrBgrGjIsjnJu9lWzA9f12y2uGdPF6OjfEaJ
 pXQkUz2yl+ISL2HFsDJAtBnDRc/tUSSe9FWTQ4TTh7sL
X-Received: by 2002:a05:6512:85cd:b0:5c5:c24b:b97c with SMTP id
 2adb3069b0e04-5c5c24bbe1dmr546211e87.14.1798050003165; 
 Wed, 23 Dec 2026 10:20:03 -0800 (PST)
Received: from curiosity ([5.188.167.245])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c581735ec2sm2605356e87.75.2026.12.23.10.20.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 10:20:01 -0800 (PST)
From: Sergey Matyukevich <geomatsi@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 21:19:18 +0300
Message-ID: <20261223181949.3763170-1-geomatsi@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/2] orangepi: bsp updates, part 1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Jagan Teki <jagan@amarulasolutions.com>,
 Sergey Matyukevich <geomatsi@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter and All,

This is the first part of semi-irregular Christmas updates for several
OrangePi boards. This time update suggests the following changes:
- Linux kernel updated to the latest v7.4 (latest, not LTS this time)
- U-Boot updated to 2026.10
- ATF updated to 2.14
- switch to stable Bootlin glibc toolchain

Testing:
- build both configurations in Buildroot default docker
- boot both boards

Regards,
Sergey


Sergey Matyukevich (2):
  configs/orangepi_zero2w: update bsp versions
  configs/orangepi_zeroplus2: update bsp versions

 .../arm-trusted-firmware/arm-trusted-firmware.hash   |  2 +-
 .../patches/linux-headers/linux-headers.hash         |  1 -
 .../orangepi-zero-plus2/patches/linux/linux.hash     |  4 ++--
 .../orangepi-zero-plus2/patches/uboot/uboot.hash     |  2 +-
 .../arm-trusted-firmware/arm-trusted-firmware.hash   |  2 +-
 .../patches/linux-headers/linux-headers.hash         |  1 -
 .../orangepi-zero2w/patches/linux/linux.hash         |  4 ++--
 .../orangepi-zero2w/patches/uboot/uboot.hash         |  2 +-
 configs/orangepi_zero2w_defconfig                    | 12 +++++++-----
 configs/orangepi_zero_plus2_defconfig                | 10 ++++++----
 10 files changed, 21 insertions(+), 19 deletions(-)
 delete mode 120000 board/orangepi/orangepi-zero-plus2/patches/linux-headers/linux-headers.hash
 delete mode 120000 board/orangepi/orangepi-zero2w/patches/linux-headers/linux-headers.hash

-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
