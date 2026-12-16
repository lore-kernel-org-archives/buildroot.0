Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B81D606A33B
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 11:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r0G1r2rP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqQ1zvH7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 54E5882111;
	Wed, 16 Dec 2026 11:25:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F_Uu22Bg41ab; Wed, 16 Dec 2026 11:25:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7C66382109
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420304;
	b=ZUGSzwi+byD14YoGDJ+gfPfGoo316Y1dhCrAHfl6qIMMNuprcPZ2KjJyFIF76o2FklOm
	 4EuP92gmk37rAgosboJID7iHKgPNZnK8Louq4s6Ixv2SBiPcqQtkGdSwdsv/rrrcjuF8W
	 uwp7R219HG1XcIu5zr8cXPoMH5vne4kC4x54p13gRNeZEN5RBPOvS1gyQr5ibfZsUI565
	 dDJ5C3kctKcujJQt0ZK9EIb9GyyH2y2Nut9qbjvYeO5CUoG6f7e4DtpL8azbAOYiaC/4g
	 BNJbxkslyLXroBjtCVY/hUw09z6WLTLbMTj+/mIrot/DKfo0fx3NfqhicdVlGFp6dZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Qw531QQ8gFGLwdlcx0c/RKtD+ja4PtwquM6FgHThgcY=;
	b=HZT2hMJV2QpcjnCfbPl0czUUuOKBchOYShG0OdEfX4X2fn7IAxqCC6LHpqPgZu7+Zww+
	 1yUXmU60g2RCd/GWRk/yx/Q7NXexNDTN6Rl2UfzDBBoScgYzk7MG5SsQ9jXU8Xh/0f2Jp
	 psqo6YnK0ARHGAFzGOnbNE2y1P8e1jzV3gezrnZeZB4hXMd2SDA0Is8Z0pEMZsjq+8oA5
	 Al59WZAyqXsLA8II4pphHIUWY28TfYHhZa7/h7jcumsxafs6tsww/1SC33Vil6cN5yn9y
	 KkwmrcNinB4S3/L4ZG911x05YfDezGKaTGBmOLCpkvinYWujKeT6QRwnjYKkTszKMjg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqQ1zvH7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797420304;
	bh=Qw531QQ8gFGLwdlcx0c/RKtD+ja4PtwquM6FgHThgcY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=r0G1r2rP/GqK8mEVQpizHVAFhbGkdHqI0cxHt7mldDyGgE7Mp3mgm2yXfrzQKSNsg
	 KZ3pGpyCQ7nB0eQF5tUY8LNBWtxoinkDdqi+ND8GJ5zwBu7K1V6v3cnTK4UQVWGSiw
	 tgocFyQmFmF6a0bZEmt4beFXrQDXS/YojW4LHSmaQc8TwuHCsl+MIQq6w1cFQ2GpFK
	 WbGfyMDFe7l9gb6xGGVBdGOmne/NrOouTeIgPn3EHloYX48AVDUv/VgUkGKr7wRUk7
	 tJY4EsmzbszNMhNuDwcGn3BITRwWT9hCjpNcjLCU5Cof5HGS76YSm5xAFN1jU3Ohhz
	 aUdCgTJeymSLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C66382109;
	Wed, 16 Dec 2026 11:25:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 215882FB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 07A518210B
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dhPcWSrWQWHd for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 11:25:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0349782101
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=RqQ1zvH7
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0349782101
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 11:25:01 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4ea2128ddc9so672761f8f.1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 03:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797420300; x=1798025100; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1HsUTLXq6LPDCGmOgiBYnKx6ML+2YAVraxTYdkEXOCQ=;
 b=RqQ1zvH7z1/we+U/xv5lJy+XI6BD01E1qRhdRVjFbc+jTBFkvg8CUZWWEQSi1XlGUS
 MxNOWT7KOe1mZmuynGpyjthUoMhsXokq0jOrwygfhRM6cYzIyUpa4bsiiywWLj7iQqPH
 WLqgKJL5HGfy9RW8idsNdFTILIVNpx6BQGMSLwIUVPhRTSydfOmb16NUBZVZ+GS1qaPR
 niQiNGi7uMMA7QMRAFhd/pvW396yneWxiiul8cvOx8It6PuY2Bb32xQBtQWTyR6uWSN8
 KlCAUbSp1hgvwaFIdGWVAqVPtWlrkTKPfDs2qsdhBoBaC79T98ubwDtBQQ9iMAi0UdQB
 lZwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420300; x=1798025100;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1HsUTLXq6LPDCGmOgiBYnKx6ML+2YAVraxTYdkEXOCQ=;
 b=kGeH42GnCnZatCmf5WYeUOr2oNnCZWQJHRN4kC8Zzg63SGS0twKycL7lpTHuGLPIJb
 hhXmmafENw3NYYD7GwAJybJWEC9oh3m8fwM182lccyuMXtB2Znmn0mbLYCOumrwi2l3d
 Lp6m280w2PEOvfTFlOei88NE7Pi5WxVC84UcUog1pcz5o9TV0IRIpll3PhVbVGT9q86V
 p3Ld312RVfU/OBT5Mz3cQL0BmR9ht/JWoOphCsjPSUtyYUO0uXKHfAyxJ7W5bi3Ug0X1
 yydnMN839bj4IcHQCmcv1jntA1JI7ZX6m26Jk1PvN4dNNGBx2PEE9dapFDYtzrJEt7iK
 z4cQ==
X-Gm-Message-State: AB4q+uGLTtvecBJ6uO/049cfWPq4Sfm4pAI3pKIvDb9wM9tsAsj/oMk4
 kWrnTOMVYDQeGDH4jRJ9sntHy2qYHaTOgk0tYjvEdW9uCk7B0+bKouu/5D8NWAx0
X-Gm-Gg: AZFdTZcaTZVcyNYULJqiCkKosRzVq/dCObE+kDogqq3HUO0Kl/CI2t4geiGCa6IrS4X
 9tlcFgpvaH0D/0fsieclUi4/LOfu9/+q29rX/2wHuSNCFjs1FZ0RqFdSee1YCU6btdnT10K/xGn
 TPQAbDhaLaRxQ6tULVyG+FwJ6sFaBR/ClnxA1kD0v4rDJ6DHSuo036C3ditVBdM2qktnCHs1J0U
 AKhiodfs6CP/2Xg7hvUdsjh+3FUKlyKH+SPkYjAbgBzJGsJQZv6MZKRJg9mc/T45pi1Gvt3TbCT
 ymC8zEkxwBj8sUGEQS6y+y0W1qU/x8ZJBgk9PlQ6vOStzZjZxeeAmgWLm2QOux2qCjfZZJmb6EI
 ytazvxVE8SRQhoru3ovKzZyW3sAskiJRMLmO1GKRS23dTI3U8kPYSV80cssM1qiDMM8FybYejpF
 83HYtwx8cTlMeAO4FVYC8I2n/+cU3wAxUsWpy1Uc9G0pvjCC3GaFkpNh78T0jnaOvhVDbDCEYyj
 XZocuUXKt5EisdGElCz89aYVGslo27S/MAwuuSaAoOyvMuPtsaGqulZr3Fl7KZNNTgyuCp0Prz6
 L59vJqNIwdwKp88uBLVIfqOU3BNXfSri7JjS7SL3pjjTEXfP3o0Im+g8lIgeFldy4swRBB5SqTi
 iXPqoD0iq86InieQyyMT+Ew0XS5wvhSV8fg==
X-Received: by 2002:a05:6000:2f8a:b0:488:88ec:59c3 with SMTP id
 ffacd0b85a97d-4ea7ebdbd66mr3812705f8f.14.1797420299547; 
 Wed, 16 Dec 2026 03:24:59 -0800 (PST)
Received: from angelo-Precision-7550 (mob-37-181-195-86.net.vodafone.it.
 [37.181.195.86]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41cf49sm4532049f8f.43.2026.12.16.03.24.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:24:59 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Etienne Carriere <etienne.carriere@foss.st.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Wed, 16 Dec 2026 12:24:51 +0100
Message-ID: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 0/5] Secure boot: signing keys and ext4 verity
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I found these gaps in Buildroot while implementing secure boot on an
Allwinner T113-S3 board. The boot chain is:

- SPL checks a signed FIT with OP-TEE, U-Boot and the device tree;
- U-Boot checks a signed kernel FIT;
- the root filesystem is a read-only ext4, checked by dm-verity;
- OP-TEE only loads TAs signed with my own key.

What was missing:

- U-Boot reads its signing keys from KEYDIR (binman fit,sign, Allwinner
  TOC0, Marvell kwbimage), and Buildroot cannot set it. Patch 1 adds an
  option for it.
- OP-TEE OS and the packages that build TAs always use the public
  keys/default_ta.pem key. Patch 2 adds an option for the TA signing key.
- squashfs can build a verity hash tree, ext2/3/4 cannot. Patch 3 adds
  the same options to ext2, patch 4 adds a runtime test for them.
- I also tried disk encryption with dm-crypt. cryptsetup failed with
  "Cannot initialize crypto backend.": without a crypto library it uses
  the kernel crypto API from user space, and nothing enabled it in the
  kernel. Patch 5 enables the kernel options it needs.

Patches 1, 2, 3 and 5 do not depend on each other. I tested them on the
board.

Angelo Compagnucci (5):
  boot/uboot: add a signing key directory option
  boot/optee-os: add a TA signing key option
  fs/ext2: add options to build verity tree
  support/testing: add ext4 dm-verity test
  package/cryptsetup: enable the kernel options it needs

 boot/optee-os/Config.in                       | 12 +++
 boot/optee-os/optee-os.mk                     |  7 ++
 boot/uboot/Config.in                          | 10 ++
 boot/uboot/uboot.mk                           |  6 ++
 fs/ext2/Config.in                             | 29 ++++++
 fs/ext2/ext2.mk                               |  4 +
 package/cryptsetup/cryptsetup.mk              | 13 +++
 package/optee-examples/optee-examples.mk      |  1 +
 package/optee-test/optee-test.mk              |  1 +
 support/testing/tests/fs/test_ext.py          | 93 +++++++++++++++++++
 .../tests/fs/test_ext/genimage-verity.cfg     | 14 +++
 .../tests/fs/test_ext/linux-verity.fragment   |  5 +
 12 files changed, 195 insertions(+)
 create mode 100644 support/testing/tests/fs/test_ext/genimage-verity.cfg
 create mode 100644 support/testing/tests/fs/test_ext/linux-verity.fragment

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
