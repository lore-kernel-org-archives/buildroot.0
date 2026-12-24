Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B1B606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cYdVnxYS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DFtXiBQR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D8CB60BA4;
	Thu, 24 Dec 2026 00:03:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fu_uDxxhrnPo; Thu, 24 Dec 2026 00:03:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5AB9160B1A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070638;
	b=Idq7f5BXkfwWAUIBGwCBNOe5UTJ+HiSZgvnjeIGior1bpXD4agnnNe/G83zKDlDxhRcQ
	 d7cvEO+3ikINZgmphDMELMHGa6h5GQbBGNRQWiTaMHSsweH89U7hejsa082/LaGtD/1cT
	 u+EinbPeGw6qcxgXk7iF2XF+Js43pifgoIROR4ZsMsh3LPNDVvXPu5vVBlxj3BgIignfM
	 P9qOuV5Yyj+7d6lurY3XfyDP9M8tSXk+2F56KdnX1EYtf4z01Vgg9XpPTII7L33HsOqvO
	 tehaRbzhImMRfOD6zcI67RVNuO5nOQks227kmVCNhNCiknODrbDarB2L2AvZ7DDZQXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070638;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ySfLDJVk3zCG2LfLx1l0Ih7e00jkoUmRCEeZcjTioyg=;
	b=Up62O8X5aBNwcKPzcJk04bj2ZzsTMoSnPBaWGv/ydNfOlFgFT5DZIVr/xDQ9Bg/49eh/
	 YpQIHy2WxDRZicuM0pCMmxjvxrDEnmFOBf01BCuvhSVOcXLk5U6459s7uGmTNrjjOBMHM
	 cGgtc/WhLMX4FSY7FFWJtNcn0k5lOdxqtjZp9oeo5PodJMPkeUy4nceabHjff7n88+fBs
	 gKm51jJgqk9G+LTkF7/DQA4Ok9FwWg+2WU1wDUmRjrezlSh6EbrZLGdL0iUE3D2FUgZZq
	 tqsaXXwFrBnWjV7pZIzyIcgHuVfq+SaB3BLo7bVs9yW6EPbGcLsxigZM7FbdaCKaSAQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070638;
	bh=ySfLDJVk3zCG2LfLx1l0Ih7e00jkoUmRCEeZcjTioyg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cYdVnxYS2MZN7Nl+Xut5vLnbNHpHiL9EbByNkjld8xZBGmXaeymffGl8QztVQ41L/
	 pejsaxwIEXh4/dgT6/ucIdmGGu24Cjd5fUg3YbywyjOPepIJ/vARvV5BslWAvfhEcM
	 271unZXzfdHPpwlNLHPcfZoWmMfiWgEBG5INvXG850DplVM8YA0SAWsOovKLjvU7vR
	 n9B/JUBUtvDI0br+ppf6iQkXWD8Jj1w8wwMeFWKpSd72tK9Jv5hLCBvig5zKMJ2xAb
	 Uo3c22WquNG752w0J4jK/GUPrnMFu7fbfVSzwR2jbQwQ0iedLAMj70Jy/37AKQb+eC
	 /GwP8Z1RlJBsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5AB9160B1A;
	Thu, 24 Dec 2026 00:03:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 716212A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 636CB401F3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Al0qx0sA4Klf for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:03:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 16205400FF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=DFtXiBQR
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 16205400FF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:52 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWJBxT939FSE1gWJCxQ8Zl; Thu, 24 Dec 2026 01:03:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070630; bh=SId97rNMJWD4RU16ES9JwNCQhVL5dGYgQcsH8hY4tKA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=DFtXiBQRNzmaGqrKDdtV97CZ0Op4tKbAxnKizNgyi85DXhs6UpP8V8VOzy50qvLSp
 IbgBiOc+3zoSZudF/pZA1IM7gQ5DSldSHS8VF9/SO+OdpNf60dZM7aor+YSSEVzAxs
 7BvMECngbIQYEH+1a9xXgpGL7LKfqpnGlRUI8zEl9G+eWJ3I6Kdh0ycp1t9llXQSxV
 Uc+9uTf1jnBdx5VzbFPlg3k7CBo2OEj595oVdEA5w5tM49hRRP829C/NNQB9aOYvuK
 z1nkCYOYS+4m7EgFzY51hui4xn6xhp3iebacHRQJdAkcTpRg10gg55xOGIa27dWplX
 sj4aA8s49Fhig==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Ayoub Zaki <ayoub.zaki@embetrix.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20251109212032.824039-1-ayoub.zaki@embetrix.com>
References: <20251109212032.824039-1-ayoub.zaki@embetrix.com>
Message-ID: <179807063085.901642.16389943817725806010@benettiengineering.com>
Date: Thu, 24 Dec 2026 01:03:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIGBtqasR842ICHrLLHKno7OxsSUenHYHECdTaIVZGOhrj5ZB/iHFMYW8t3mlXSeBmpRUM14O/bA4sWXpqC2eSOUByLmmje89UXf33mj0WwPsZXwThXL
 FuxrJLMk52QotuF/CdzZqJytBNo4KktF2DLdkBPV7Aw8e/xT6oaHTzBmURdwE4V/pwrBoFDRQb+JYyx0jqkqkPkwVriAenmcRbUl7rbwvMmlzVxqMo+WdjiD
 WOMJuWKp7o5tRK+rGPD7Uk+LbKBatU2nCLYh4Lo4CFc=
Subject: Re: [Buildroot] [PATCH] boot/systemd-boot: introduce standalone
 systemd-boot bootloader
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ayoub,

> +	depends on BR2_i386 || BR2_x86_64
> +	select BR2_PACKAGE_LIBCAP
> +	select BR2_PACKAGE_LIBXCRYPT
> +	select BR2_PACKAGE_UTIL_LINUX_LIBS
> +	select BR2_PACKAGE_UTIL_LINUX_LIBMOUNT

Master also supports AArch64 and maps it to aa64. Please retain that
support when moving the option. I kept the independent
BR2_PACKAGE_SYSTEMD_EFI setting when rebasing because systemd.mk still
uses it.

With BusyBox init on x86-64 glibc I got unmet dependencies for
UTIL_LINUX_LIBS and UTIL_LINUX_LIBMOUNT because UTIL_LINUX itself was
off. The build then stopped at 'libblkid is needed to build libmount'.
With uClibc I also got a warning for LIBXCRYPT, which requires glibc.
Please check which libraries the standalone build really needs and
propagate the dependencies for the ones you keep.

> +	-Dlibiptc=disabled \
> +	-Dlibidn=disabled -Dlibidn2=disabled \

After enabling util-linux and libblkid, Meson stopped at the unknown
libiptc option. Neither libiptc nor libidn is in systemd 262.2
meson_options.txt. Removing both let me build and install bootx64.efi.
Please also fix the indentation in SYSTEMD_BOOT_DEPENDENCIES flagged by
utils/check-package.

> +SYSTEMD_BOOT_EFI_ARCH = $(call qstrip,$(BR2_PACKAGE_SYSTEMD_BOOT_EFI_ARCH))

The default Ninja target still builds systemd itself. I counted 1097
commands with ninja -t commands all, versus 44 for
src/boot/systemd-bootx64.efi. Could you set SYSTEMD_BOOT_NINJA_OPTS to
src/boot/systemd-boot$(SYSTEMD_BOOT_EFI_ARCH).efi so this package only
builds what it installs?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
