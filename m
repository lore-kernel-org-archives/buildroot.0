Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF12606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j1zSh0hq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUxj+Q8c
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C1925404E0;
	Sun, 27 Dec 2026 14:41:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xf19t3RiQZGz; Sun, 27 Dec 2026 14:41:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C0AAF4054A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798382484;
	b=fjapn5sTN5Qw7hkfpC49TkUM6vbU22QrhXnCwIVZ+72/jIn5bR0CLLGzZO9mPJ9uIacX
	 vJS9Bh/HIIe0dC3PJhVExSDYECt6+q4BFBJcFPrt5f6aPTFNFkfZ9ReJSLW9jpn1mk40e
	 YhS802yHGqLuyILXtX5H+p+IZzu7IE2DnMwkf68QaOzkPZpAj768b5ezVBkrb80v24LAt
	 dz/4RNw7F+K/IqJQRtr1NDg6m+v7LYlkuP9R50Xj8/kr2C+DnWS4UOYpfYENoBcn95jRU
	 io4e0taphG5VEGrin+cewD3fZqyivJbYNitDnci36BaQcFVtNrh1L9P+W+vzOtLaEig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798382484;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=yxb7gw+rlMHcLzMsUHXsNcJIDQ1PxrwjS3iECRNngM4=;
	b=Rum09PTlx5COY8d3KFw5IMEjXhmnkzj/UQDkd4hLc/GRz86KMsEZsRIKY8NgPOo5R7CC
	 esJRUdra76de10Poezz8Ng1vb4V/rmHJIN3nCc1PFxXm+y0G3vP80YV5yIWtoyrIOh2rt
	 oHkxdXW/HUmChiao177BdpDfO7g8A7q7akfuhrQquu0RckZm0LwTsgFbBb8BUP9GurToZ
	 aEMGymjHPcc9p2nUnfsGoBcwEIJ/xSEBxDrlVJDCEqJ3dNQht7JIfa9qUS8FwJcdlBN4B
	 wtYGeNX1hgOFqs3+wtTpI3J9mJ6nFTmT83BiJd3wcUhkPMjRn54YFzuqVgr3iEyCLrA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798382484;
	bh=yxb7gw+rlMHcLzMsUHXsNcJIDQ1PxrwjS3iECRNngM4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j1zSh0hq75oxOu+7tAb5yFf9SQ3ZzGLH8TG0L+ad4cSOSalihBez7moi34etB60Z9
	 IGru+59w8xm9h8jziStmXe6AkeqVGey4n4ArcQkinym7bvzyNqci596Y4RbXnpxOQt
	 S+9eLnChg+z756TsXB04syR7jxSL67AH7+PHvojq+cDajmY1rYjlXIWDXnH2qR3j0W
	 3TTsJh2u/AgZCgBjGvkU1ro+48SioVbTMoX8s4GyGesKQMZrY8nhGFNrsxlOaLaTqr
	 O6tEnltRPc5rZVEqbNtrgYhZyvy69JQc6xUXMB96k1LMbgjV5rNMQ+t7ta4toLCJCw
	 Bl4i3fu/dxSsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C0AAF4054A;
	Sun, 27 Dec 2026 14:41:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A77E5345
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:41:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 89B064009D
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:41:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id edwlMxN7nt1G for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:41:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 69DF74007B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=FUxj+Q8c
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 69DF74007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:41:22 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4f1506ad89cso1094151f8f.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798382480; x=1798987280; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=doNUmGxMTqs8yrfQQkj1UZ4p+ModXiG0v2nLsX/E3jI=;
 b=FUxj+Q8cXiXtuFEIXp733vJdKP5gRDorszxshQYNZpBrZBz36+63y2GjKw/QAbwfkg
 u1jXRTZPEERTqebW4bFHnGPbs9mTb+lTC6tMQ75nNNvTZaNCQH+AohCnZPQQA2gyMMJO
 rBugzJKFCxBSlNGDt1b72BnhEbaU+VppU5E62Kjld8uQtUcd2gKAJYcLZrT+o38Kcjzp
 mbXTLZEv5XTp2b3UNpCqN9WvxK0zWux5hRqUfmUmih/U58Fj1i9io2nYeh/6OmfaBVzC
 jOSPwy0gECjNiDnda1WzMLo9VDTsZOGNLNNqb8J0o7iRH/8rprKFm0bR2V/fg0d31qcy
 uXTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798382480; x=1798987280;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=doNUmGxMTqs8yrfQQkj1UZ4p+ModXiG0v2nLsX/E3jI=;
 b=fG/Wxvc2iKyJvayHJCOOabbzjYdB0OYQ790gD2lnUjeBdw27NG1g+6K9hB5C6ZuQk7
 9FIT5iCXzZCZBvCWoDmrOjtBP3Iqv82JZpuI6uGgKHyb60BiVt8CmOcEsFpOPf/i8yuJ
 XK5TDF2/lKESiE4ImOHcscA9CLo+JYaOiHjg/zosHpQnOvm6OpdaYeW+icvOmFFxcFSz
 3r2+SJFiLbK9nEUVlpFy0krjbTtRruaopVBO+v56maVdRKFWx+Ck5pzsBhRHuXvY1IQR
 JeYQY4ImUMcR3axSZPI5+xB+qL3H0cZeIkL/yemboJgww/NUGja2EnEBLObjnHCpo274
 o9hw==
X-Gm-Message-State: AB4q+uGPRMtfpBVEOSYPCaY4Xhql6GUuXwYsWXxjfuaN1ta2GqkFzVma
 BTiv3YEpAwXS25cCCkz3YjWZub3lc0BjokRiHrBrxDYTVaDaE+J1gG+mrCVH8e7l
X-Gm-Gg: AZFdTZe5XYOEmktKO9EK8Q+7rHWx+1f9fn8KWXHI4Up6dV/u4UUjyBE5tKv1j9j8agh
 JpR4retf/15+Kdv6f9/ZLUFlYAFCuMWugJEoPYt3sMgrbL1zjPFvA1IobQyIVS65iBTFCw1ZiM0
 35ZEwPGim7WNiVeUzFTKQXstb2RSAA+wbaidqOawx7rtGd9vUnC57DATufYaCYzerhuKziHm7Q5
 M//8yWu5kIqRobph8J4tpyREA8zJg+SIvkR8fapx3I0CgOjyK6lY80LhrfhgR9CFrdZbetUHs5g
 +y59j/Xu0Xhxk3ZgzSCZSdIrNhzhoJNMvGkcyF+aSkX+tzsyHIDzTXEUtqMb+6UWTAETPYXI7cK
 FNhrSp2XsrqiFEUXk6fonc71fwEjcldemLD/JYt6yuat2WXtYdrbSZfw7k6jexm6E2gFU7uQFMy
 spSu0HszxxHZX9szTIpImcPME5+91R0t8jWb8EIdlVnd/l32jxKcvEKCWXkgbSCfmPfSZdEzy76
 1qbPPIslNoUefsn9+yMd3zcews6MZX2cniVoxPxO3G6oq0O2aWRo64wIPWJ1GDQ15vp+kKK7wGJ
 5ocykfhqJfFgyuBI/0RHwX9J8DqPS6ZASoiobemDWJLevy8u2RYUnBLS0TJDNc2ZVGcMd7eM
X-Received: by 2002:a05:6000:188e:b0:4f1:5768:1422 with SMTP id
 ffacd0b85a97d-4f157681706mr12017701f8f.39.1798382480233; 
 Sun, 27 Dec 2026 06:41:20 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm52526036f8f.30.2026.12.27.06.41.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:41:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Cherniaev Andrei <dungeonlords789@naver.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Adam Duskett <adam.duskett@amarulasolutions.com>,
 Adam Duskett <Aduskett@gmail.com>
Date: Sun, 27 Dec 2026 15:41:16 +0100
Message-ID: <20261227144116.80740-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215022635.3586265-1-dungeonlords789@naver.com>
References: <20261215022635.3586265-1-dungeonlords789@naver.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] board/mender: switch to edk2 from
 buildroot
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/26 03:26, Cherniaev Andrei wrote:
> Tested on the host machine

The idea is fine for me, qemu_x86_64_efi_defconfig already does the
same.

The commit message has to say what changes and why, for example:

  The readme asks the user to find an OVMF firmware to run the image in
  QEMU. Build it with Buildroot instead, as qemu_x86_64_efi_defconfig
  does.

The test log and the script can go below the --- line, or be dropped.

> +Note that OVMF.fd needs to be a valid x86_64 UEFI firmware image for qemu. The
> +easiest way is to generate it during the Buildroot build by set
> +BR2_TARGET_EDK2. Alternatively it may be provided by your distribution as a
> +edk2 or OVMF package, in path such as /usr/share/edk2/ovmf/OVMF_CODE.fd .

The defconfig now sets BR2_TARGET_EDK2, so the user has nothing to do.
This is enough:

  OVMF.fd is the UEFI firmware for QEMU, built by Buildroot.

Three of these lines also have a trailing space.

About your board/pc patch: pc_x86_64_efi_defconfig does not enable edk2,
so output/images/OVMF.fd would not exist. It needs BR2_TARGET_EDK2=y
too. Please send it as a new patch, separate from the
board/qemu/x86_64-efi change.

Changes Requested: https://patchwork.buildroot.org/project/buildroot/patch/20261215022635.3586265-1-dungeonlords789@naver.com/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
