Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7591D606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dvlMdF/e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EWObQ1f6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2044D60AEA;
	Wed, 23 Dec 2026 11:09:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ezq46MAjtpTS; Wed, 23 Dec 2026 11:09:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EDDF860AF6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024183;
	b=Eq1Xb6UeRjUUp0WUMiaN200jd1jDsCbnEoJKOaesfF2m6Sx+Td5fuWuXD6lvO2642+L4
	 svev8jPJ8gp83sEA7F/dEOEYYFRWBGLICErJCOdzBRKbMR1Pj3ZZpeSa8mnqTfcocPHg7
	 HPPBaQj17Mx4D2Bcmw8pozVujfVvUIjkHxvOHORgajtFEXt20cc0SOMWHM3pJWb+AjLxC
	 HFtSdYnPEE+mRweMPkwtiouQmeopfT/lBF+KcbF9wNH1cv+DMSnJM4e0MS3st0Kef7epb
	 L9SxPJN4/uAYecyRXWuqwYPWjLSPseBooov1szV6yb/qXZWrBB2kqMXFq/VDstG4hIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024183;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=oJYZ89u35Z6ERNzCZGKBpEFp0VASvVbhAydeFbRLieQ=;
	b=aEvG+Dt5dghkHrztBqXB3kOXo7D8nQJvAQkVCDSAeOi1BoBEL2HOFQwddJeXdcvK//Sh
	 E34LUxfUDaXXL1ns64BMYjwbwJMdFDygrbpueR4fyd05ZEMXop6tB9GYMe2rY3JxKmmSd
	 A1khXkg5rg8kJUfdE9qFG6U2oYPAEKHQLxWj1o6Nb2S4Nuy0XI28WbHg2rzSi7wOdmOL9
	 vWTQc/jcT2jS+WiqeqZQOQWRar5tNpRmaUlMX5Uejc7w20X+ePqvfhzHfCLRTdJcX5Ixf
	 /GHlves8a/Ju2Y2EIOHqVNd+lSREyNEbPPIGbscmd2LS7PrflDvtE0DQM0HvudQqThQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EWObQ1f6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024183;
	bh=oJYZ89u35Z6ERNzCZGKBpEFp0VASvVbhAydeFbRLieQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dvlMdF/e0iybxNyszLOsIJSyFhfcdF/0KBCrizAkqOTSRRuvKh1+/kVklWOSAMM20
	 mhlOW2YCGs+jTmu6Sqrx5s56ijh+3DdRT+JDuy54DjnnQubo0Qc74aNP4Jvmy6qY8j
	 y9zwyEbS/MlodU210G2sfDFlOLGmyPCvKWTF0RmXTTQK/NvZq5Ddq1QpuSWyRr9ZOy
	 iDx46kPvL/I09wuFKoUs4BepHM1LHtxsO/E5MnRuc8u0rO7vLOzjeqUWuVmibGiLKO
	 JsZyxq7fcbd+vVoPhhtS+Omn3Yran3kKQZ64ibpZvqBSswWzILeGORwRmBEqFJb5DR
	 Lmvf8gwnpAoDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EDDF860AF6;
	Wed, 23 Dec 2026 11:09:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 35C8D35E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 26C7B60AD2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d5oWORmr9hNp for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:09:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3A4E4605F7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EWObQ1f6
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3A4E4605F7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:38 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKDwx6FXX6VShgKDwxiLoi; Wed, 23 Dec 2026 12:09:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024176; bh=B89k29NKBs7ApRb9xNukYzD41JEvA1GGSC+7pe9w6w0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=EWObQ1f6HlxfOT8zzwdr+FzZOtXefelgDz/fpFZv0e6riKoqHFkTuvux/Bdm9MfAS
 LJgHX2q8NV+1OyobSx53naLZtM3mjhZMwNp3KMlEsvqbXa8yXxk4FpH3yfMDQhaDIP
 TcZfpGJw0vOu3rEp0FtjzIE1D1qOOAn0wr71tYp85V0KPwq3aPZngQBnImkkVKrIkK
 w7dL5OZCw96FCyXbcfUV3sxMybB2sZKLsYldrpClrDj/BnY/4RrvQdm3Wrt2FgTOhy
 aHKGQWGVpObvwJyWL+3eE+d/lae9CBjwA7mUQQGKJjVPFQIoB97AH5XT3vUtu0uyhv
 BFd4kA8YiqP0Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Christopher Obbard <obbardc@gmail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>,
 efibootguard-dev@googlegroups.com,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed, 23 Dec 2026 12:09:35 +0100
Message-ID: <20261223110935.1743232-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260618-wip-obbardc-boot-efibootguard-initial-pkg-v4-3-65fa5eb2acf4@gmail.com>
References: <20260618-wip-obbardc-boot-efibootguard-initial-pkg-v4-0-65fa5eb2acf4@gmail.com>
 <20260618-wip-obbardc-boot-efibootguard-initial-pkg-v4-3-65fa5eb2acf4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKduSMQ7mS2z28yj8kDM/aQ0DjLm3lhhiawDULSfx7XJrZlJs9yIQl8c8Wea4Wwc987NDnPwVTokSWC8d6QMkyfhu3QF647ACYjSinbHXRBCDiYYxGs2
 Hpmp8kDbctyOzIxcEGufUzo4kkHpGAFj+Itu9S2Ntz4tDayd9YvWMKeonjslWXweaCPUBmMU3HZxtJ/l1pmo3x0wwF7guuJLHyHQRmYdstRr+n6LTOyzMQDa
 kd/4pM0mGUIhURYpedlq3EUIA857wDEt3+7uqrC6IaxG0EdDQMyYiCBAiLpneP6ex8MUpt/Xk3ODUa8yDdbaLRljdAtNZmKCd6E8Exveg0ekunJEJ2LFfzJl
 xd9pmdAFERhUTz6bkXXnGLE1sSxjag==
Subject: Re: [Buildroot] [PATCH v4 3/3] board/pc-efibootguard: add example
 EFI Boot Guard recipe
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christopher,

> +BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_GLIBC_STABLE=y
> +BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
> +BR2_INIT_SYSTEMD=y

I tried pc_x86_64_efibootguard_defconfig on master. The stable toolchain
has Linux 5.10 headers and BR2_INIT_SYSTEMD needs at least 5.14. Kconfig
silently selects BusyBox init, so the systemd watchdog configuration in
the overlay has no effect. savedefconfig drops BR2_INIT_SYSTEMD=y.

Switching to BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_GLIBC_BLEEDING_EDGE
gave me 6.12 headers and kept systemd enabled. Could you update the
defconfig and retest the watchdog with that configuration?

> +	vfat {}

Please put the closing brace on its own line in all three vfat blocks.
utils/check-package flags lines 2, 9 and 16.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
