Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DD2606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 18:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ab27QeJD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kgo+RH50
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1651440C99;
	Thu, 10 Dec 2026 18:01:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JyAi3L7-e6of; Thu, 10 Dec 2026 18:01:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8630940C9B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796925691;
	b=SQeps/1cO2a2RP8qgndYEgZxONG6XgTzmVgRPhYwiu9sGHsleTusLivHwmUmTw7aCpOT
	 ESr0QkLpZJX4t8N3phH3MhYpJc0Svq87xS/i8w7TSQhc7YYpKkorPw3DhWxXIb1Bqg0Sm
	 359Ozzf2B7dYx2Ct9QKFO+eafehchxQqdlwwcqGsmakGtZhr1OOHOEXC5fLnFTKkV7Imr
	 bhkGaKGrjcblNgAQBKaDWvFQEl5mlvXpqmqQoDBI9ArZvNWGJlwZ85Yc1k64LySnBbN/c
	 ritw2DmyYL9R59lx8DRVl+P/wwbwTF/y4o74hfJMU9AHP1OILhtkvnuU/5jrcY9jCKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925691;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=FOKRiQyNUF2xwOiJzoV3DRXesulK0PKUw9DglOQxHr8=;
	b=Ya2f45PJoKL8L4C/xbbSXrgDKAIBgbvIDKtR3NDxu3I8UY7+vRp354HCyPoahYe+hoGD
	 fbeiCftBFtvt7mW4ogR2aN+QhytrIkCuAb/tiTK29M/JJ/5gwx6vT8n4XhvhHgjunyAtP
	 1w5CFOwgvog5z3OgqxWloSU9g7XpIpmMFEK01jHfx5IBqnVEPgx4dxlroVdlw7kPrW99C
	 7WPMF+GozwK5p3bmqPdvC07HomVlGbbtxx4ue2830cs7Fn3wn7L4m/3CdqQQhhYkwhH/R
	 4QHjYVe6pDiasxBpfIHrGeXHoCz1YLMAb+BuZalSrM1KEcicWBoH608bc8IWl6uwBww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796925691;
	bh=FOKRiQyNUF2xwOiJzoV3DRXesulK0PKUw9DglOQxHr8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ab27QeJDSeIEqLdopiP/rW0Kwjm1eGW4JnnTVJED3Q+1cbZVM+iNBbq6yQeFFO08L
	 +Vw3uGUgQOwy9PRC4XCd1WLjRf/IvDy+t8tTHkne7HY2bmpKdmHaMacnSEJi5TyEyd
	 MeiNkKEDuoONtP1paITfWiU70nWFGhw50Ys6ON0TD1QEvjGCaPDdxGn2mnTZ1bUjoU
	 7qUnN/+lTxOHTx0CgUW3pwzdFmOLBcY2PaRTXCd2e4uMqhKHFRHMpMStMyKahrZeA5
	 dUCOUHZRsNQcBydfz/LI3CfY0yL6Vyi5QJg9FhxIqx8VN/qL+jCt5/CQcDpu7DCExh
	 VjtnwB02aRkaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8630940C9B;
	Thu, 10 Dec 2026 18:01:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F31F6372
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:01:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D886381FFC
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:01:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I0NDDFym6xuK for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 18:01:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2978A81FCF
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=kgo+RH50
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2978A81FCF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:01:26 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id biSKxfaYU6VShbiSKxYhEK; Thu, 10 Dec 2026 19:01:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796925685; bh=xlY53t4eExYLed31912df174xE+ZW0BKwjshjWtdceQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=kgo+RH50VotmrEoWWLhB1DgfAQbxCbLZLCqrpx+X5Qdbp4PrPhhfxF7g7c4fYLcT5
 4Q8Hea2B0iuqMMe8wLchtP5d5vWXbGrXtVpX8z3ZU0oq6SBo6c/aA68UlpziHE991V
 KuLCAGDaORVriQgtWrQvFJzVIg4iem3cwlbnjU9LqoLbKcOwDogRqX5UTLy81Sw2hr
 zSLDbJHJgmvAD3kfnS0PNkWZSbQnkUXQihxvOQ01Up9oKOMeYu+ZXkzLYAg0E+7loQ
 ARgfK42YRhJCHYovGAw+wEIzDeYaeeiZfDWXisAwFPJy541GG/qpiC5G5FxAv17BPv
 xxcGEaZ1IzigA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Matt Silva <dev@matt-silva.com>
Cc: buildroot@buildroot.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 10 Dec 2026 19:01:24 +0100
Message-ID: <20261210180124.1623902-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250111191324.4615-1-dev@matt-silva.com>
References: <20250111191324.4615-1-dev@matt-silva.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCrGcx5DjhyFiBK4IOmSFn8H2icbGX/FFOagRZAFn1SFpEcjkVwFSAx831gxSbixWmt5d9Kbipvtyi2GG+eIE2oNpB9Gndhs8uY0Rm/bVByOs88r4VsX
 OXDegex4DyeCs9ImIO4UZC7Zgljteoq8qheJVwb21nl2+enD0GMAgZfc+ebCaHijGb6Qfh+dMA/YC/BKUUAza1S/Kq3Si6zufJYowQSChYAdxJ1EOHJ/DHik
 cudmtEu/bBHpZIwMxnDmORxRTCIdidYpaJWt2CNTN21rEft5Qf46+k2acKCg035b
Subject: Re: [Buildroot] [PATCH 1/1] boot/grub2: Add disable shim lock
 config option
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt,

On 11/01/25, Matt Silva wrote:
> +config BR2_TARGET_GRUB2_DISABLE_SHIM_LOCK
> +	bool "disable shim lock"
> +	depends on !BR2_TARGET_SHIM
> +	help
> +	  Disable shim lock verifier

Please expand the help text. Explain when this is needed (UEFI Secure
Boot with GRUB signed directly, without shim) and what it implies:
with the shim_lock verifier disabled, GRUB no longer asks shim to
verify the kernel and the other files it loads. So unless another
verifier is in place (e.g. GRUB's gpg signature checking), Secure Boot
then stops at GRUB. Users should know that before enabling it.

> +			$(if $(BR2_TARGET_GRUB2_DISABLE_SHIM_LOCK), \
> +				--disable-shim-lock) \

The option sits in the EFI-only part of Config.in, but this flag is
passed to grub-mkimage for every tuple, including i386-pc and
arm-uboot if they are enabled together with an EFI one. I've build-tested it on current master (grub 2.16) in the Buildroot CI
docker image, x86_64 with both BR2_TARGET_GRUB2_I386_PC and
BR2_TARGET_GRUB2_X86_64_EFI enabled. It builds, and the flag is passed
to both "grub-mkimage -O x86_64-efi" and "grub-mkimage -O i386-pc".
grub-mkimage does not reject it for i386-pc (in grub 2.16 it only adds
a module header, useless outside EFI), and bootx64.efi, grub.img and
grub-eltorito.img are all generated. It would still be cleaner to pass
it only to the EFI tuples, e.g. through a per-tuple variable like
GRUB2_BUILTIN_CONFIG_$(tuple).

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
