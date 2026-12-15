Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65987606A32E
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XIq5TjUG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=hVi/FGAY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 43202810FD;
	Tue, 15 Dec 2026 16:00:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H-UOiF_8KLj9; Tue, 15 Dec 2026 16:00:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 71F908110E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797350403;
	b=DJMxyCozxxHwVgKwjAWr5I0qlL0uXHT3z0MkeafO3WzFEGiBrp2AzWcaYAXk3z7J8oNT
	 ZMZGJzgidslUfg46eFVzUkMF/t6kAr2Eyi3n0y2R2A4iD87WJswiQD2JtOBd9kvRjj6Vo
	 i4mJWMCtoOdPwGHxCSBEhJNOZtvUnWOuqHOn0QH4aV+Xb3BQrCpFysrKRHJzDbcED3hOj
	 +T5Y/hW931A59k8PETLRZAyRQ682/IV+6KJhTI1oXQ/K+Kcwkn7Vft/wx5IqNOlV8UOhF
	 iJRRr0XjIjAVC35Q9OAh1AFkj1Hsl1xJSm30XH8tbpxJ08/O3IDD8OASM6qnOyUTC6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350403;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=TfEzfvhcwUwfu+OzGcmcTLFn+qj8fpO1hK78zs65rKc=;
	b=oGzgBwzpnOSZ9OrFIl5RcdFlfKSU9OXS1Kbm9+0QKm1oY8wSif9fzbRsZaUJNobFvke9
	 UBt7rZ3KsvToPO1xgd0K2hY0tyuB9YJogkStYnKKEAhOCCR9hyoPe/UCub6hbtYcD6hRl
	 R60XYxenbt6YvoG6GXqyWOxhoIcP47bpOUziQDEVlsKS9zCWdpiEPo+QW9KrDvGiD4D4c
	 vEO8c1/zKCDbUXg5Ywvy7OiHurVdoegOem1O9Aj9q7ZyLY7mMiGtaiY6tVc2q8VeNqVeZ
	 JthhDq2hyNQaByWwmBJEcLWH78f16RXS2HKMoCk8GxMrgvXIpC8TnoDgeSDKkfWDMug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="hVi/FGAY";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797350403;
	bh=TfEzfvhcwUwfu+OzGcmcTLFn+qj8fpO1hK78zs65rKc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=XIq5TjUGds8j4lu8Qp2Mes4U1mw6ssgkbNs8/fFuWMjgZjLYlctxrXHaFeT2WN2zg
	 uPaDh30VEVpAZ2CoSHUPCvVoGrAqmp/KeoMmlRiPODCaD6OExSfkKHVivCh19vrA1N
	 FPGPba+cK/57ldacrOTur16KkVotNNnOq4zBd4wLyJrsFceLf4SqrzCg5Fr1ukEh31
	 cfoYBCx0j3P/TaAXjp0KefLrTEkW2+uI/3telZwh7pmNtP+ex3apF75VFEINixSa1J
	 sv90sL92R5Xzi0Kjb3J6Ew5gDMM3cuiHi8oQzZEZndrO9XOfQ2j7YKrJTCqeKMl1rD
	 pqxw2/Qqh5bpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71F908110E;
	Tue, 15 Dec 2026 16:00:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A7284364
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 16:00:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8D0118110C
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 16:00:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ulq2CS8S2FOz for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 16:00:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6912D8110E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=andrea.ricchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=hVi/FGAY
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6912D8110E
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:59:59 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso9283085e9.3
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 07:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797350398; x=1797955198;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jMhxWvsapu4T65KcF0H5EEAUNwgOjWCX7DXqrYtN1WE=;
 b=hVi/FGAYfisF7huUhk6+cZtmP9x8QP8VPFvXy+oCTYM7Yfx1uZDTF4dgrKSVmO2ZpP
 TTHkUiMuwxEx5Kkr10tlMHuLB9EBO75hO7SmBvpgFiOrboMFnJ/1HOSf2IRwDPAWuWSd
 MenG56skA4/TVEt/36whuvCVRjeV3oAbvwaKw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350398; x=1797955198;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jMhxWvsapu4T65KcF0H5EEAUNwgOjWCX7DXqrYtN1WE=;
 b=naXkuUK2sKVuMQwZ5I8Qo099J3TN2GwohFuDXLsIACTyKh/77zEuQPenoyk6SLQaBn
 UlxyHOBEUR8Ra9Yx29cOKXLZ7tT62Y6JHHY8pr1Pd3UTprH/8KUU3/eOF185/UH2IVo8
 xlxbK3XlIFQhLShlhsBou17OlAFHE7LVr0S53M2f8hHxcr/NYlcPvCMt8Pw0CnkbspkB
 n54t+41LVV+8qhN7QqD/AVXnpSPozO9fKEaOwCSMKK9hJxnwkB2xmTvpa00+gjfaTYXj
 qvbmO1j/v5A/m0kRwwdvNqvEWkiXolAOsaTrTFgoSE05nP0WjTTNF3r0tve/v9ltgkyu
 gOVw==
X-Gm-Message-State: AB4q+uEn9AG0ykfWHPJ+u/eTDLDRExzrMhV9WewHs5RnG/J4RRKDf7dN
 u0W1729RSDmblaoatiXJfgV1hr9NPISHxWHTFljgcpf1Cyh8+9Y/iURyTMAMBl+Dd1MLn4AkYN+
 WDMO+i4yvuA==
X-Gm-Gg: AZFdTZfobBFKzsr5skL2MU+oL3ceTzL/OkSWyspGlPCHzT1XMIfkOTQlB9R+AKyID91
 +uZXcZZLv2V/980pVjJ69T/5sLN+AD8JoQCzWNFeRdXCfLF2RdDHbRhfDisnV6qSOHUpfjXMlxm
 mxQOfsfmpYUyHymI5ueFVkTI+1ifW0NXp9bhOihFxUgUbHVGAxX1tyHJp4urJ11cjq84ovhGsWk
 2qKU0+AyOrmhU+cgawlprcOsfwrrgoBDBpSBJe1ewP8YOvymCcwS3Ix9bt881ImsHoVGGcZfr0x
 rBKlx2I7dZJxYcYS5dPv6FhzpfKO8diD0miVOEr/BTHozmH5u/5XOBS5SE1pY4WWDrjm685FslN
 n9pALQrYZIk1v3rJwuoHmoUji8zss9VhCiVMxXdbMeStSAPM2cA7rJL99EtCIAPcowTru5/O7Mz
 Xv0Qzq7fyeV2wN2xtTtcEq+gzUWDkudkQZhcsJFgtJwgMJuMVpr0vMWRV45Ge1L2tBZSsTfGhFY
 R9sRLZC5ayVEJCmwuAc3WOokcalUf413NGoFZy5T+gyM0AP976/Pz9tHManVNMbX45YsuLczDVH
 ZPkz36ZjRvVoXoT7oH3/XeQJMENDGeCa5gWBtOeFENZQ/t/N1GLpZuVeAOBBJn0xv26lO8bM+vT
 ONZ+7aygMdszXyLuIROpeT4NSN4hwdGtIxIWBnSAFs/6teWax+PoHMCCPSnoIY6PXSYbitVPxEM
 eU/LE7K/2m4DpaDw4OfGJbH49A4orqcS3ghao63fcG+kzv3sBj2BM6Q7mnZA==
X-Received: by 2002:a05:600c:3488:b0:4bd:8d8c:26c5 with SMTP id
 5b1f17b1804b1-4bd8d8c281bmr40793965e9.0.1797350398067; 
 Tue, 15 Dec 2026 07:59:58 -0800 (PST)
Received: from rcc-ThinkPad-P14s-Gen-5.amarulasolutions.com
 ([2001:b07:6474:ebbf:b022:970d:8460:bb8b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfe1070sm71520345e9.15.2026.12.15.07.59.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:59:57 -0800 (PST)
From: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
To: buildroot@buildroot.org
Date: Tue, 15 Dec 2026 16:59:55 +0100
Message-ID: <20261215155955.120438-1-andrea.ricchi@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215154930.113166-1-andrea.ricchi@amarulasolutions.com>
References: <20261215154930.113166-1-andrea.ricchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/1] package/python-shellingham: add
 dependency on host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Andrea Ricchi <andrea.ricchi@amarulasolutions.com>,
 Marcus Hoffmann <buildroot@bubu1.eu>, Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Until commit 13b242fdaf777fb85fc3bf10ee77007816954705
("package/python-setuptools: remove obsolete wheel dependency")
host-python-wheel was pulled in by host-python-setuptools.

shellingham still lists wheel in the build-system requirements of its
pyproject.toml, so it now fails to build when nothing else has
installed host-python-wheel beforehand:

  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Fix this by declaring the dependency. Both the target and the host
variant need it, since both are built with the host Python interpreter.

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Signed-off-by: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
---
Changes v1 -> v2:
  - add Fixes tag

 package/python-shellingham/python-shellingham.mk | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/package/python-shellingham/python-shellingham.mk b/package/python-shellingham/python-shellingham.mk
index 7253774d..6617f4f4 100644
--- a/package/python-shellingham/python-shellingham.mk
+++ b/package/python-shellingham/python-shellingham.mk
@@ -10,6 +10,8 @@ PYTHON_SHELLINGHAM_SITE = https://files.pythonhosted.org/packages/58/15/8b3609fd
 PYTHON_SHELLINGHAM_SETUP_TYPE = setuptools
 PYTHON_SHELLINGHAM_LICENSE = ISC
 PYTHON_SHELLINGHAM_LICENSE_FILES = LICENSE
+PYTHON_SHELLINGHAM_DEPENDENCIES = host-python-wheel
+HOST_PYTHON_SHELLINGHAM_DEPENDENCIES = host-python-wheel
 
 $(eval $(python-package))
 $(eval $(host-python-package))
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
