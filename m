Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A7A606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sp/8RZss;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Gs1XOjFP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FCD460B1A;
	Wed, 23 Dec 2026 21:26:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WPuRnWHYrrIK; Wed, 23 Dec 2026 21:26:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 558EE60708
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061208;
	b=CuGA8BtUikD1klbk+ZiY+QCNNSdNIz6AXq6Zy+VbifAUVSlTZ7KZS69C1N5uOeZ1+KCk
	 B6CEiHRJrv/1yAgRltsGfdnfZ1QpM4xlQfoz8OHO7ZJJzjxIR9wXjvn0ByaoR+76x9O8U
	 ntvg8vUM4P09BswQ1mpZWXR9f/mkcQ8x5U+QaZhtJQwlDwHJnN9u4pETz0ik7jFyVqWTn
	 dwEf3xD2rBcsBBcyraR7HuoMRG3Y+hHPa0Npf2vIct2oSFXyRALVrBW2mcuyjsX2YZE+D
	 MmQ7tDnJmubaCxD1yazfMn50g98xig4s+AlsjQ6gIzif6hOQzYo1rLi03FzDv3EZAkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061208;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=4E5/puUo4moNWTlnV9kT6M3YajN1GaFqooPbhFdE31Y=;
	b=AAmYlKfZzMhZHWVVruy2WrBe71Ey6EJPSPBSeAyUxqmtyRJQRm3dWI2lVWIOPLynI8qv
	 wRvUWGVgLoxLsZTtPZXk+CNUtns6nEyYR16gb67ixS3npOOnshEEHUC65LjvI2JNOJLt8
	 flbeAiahexB0H8Wb4PHdSizPomYsQDghi4460g1h/57px3gNDGS91EXsqllHMfQLaUqiN
	 HzrduyMonz8MLe79G6g9iWnleobu+E16Io32GaOZUwH0SGvcG6lqFRsgTfvQoLO00kWMv
	 225eFpr6W5Lil8jJS9bjQ5wucNYMHORasBoc5Mgi84IjAR1tQ/pdfBAWZrGmr+OrA4w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061208;
	bh=4E5/puUo4moNWTlnV9kT6M3YajN1GaFqooPbhFdE31Y=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sp/8RZss7Pb71MIgLdPDugti3ohWWwuOCEHlBDRCjuRHLKGw0WJRB2PpHVFgZYtQ0
	 KFPWMMl2BlpDr6d35CUquPel6ynER1FV30Ux236eQdOo5jsElsQCF0nINtzmGSfPvQ
	 fJoJb1kjv5aCIqELYd7ewbz40fVnM38FVTtRfZRQu4PcU4NIq0AB7wyYh3nr0NTiQQ
	 YLprfqdBlK/LLaeC+P7tv0gOQdLIPPtetoNL0InKR864tgnbyJy9UtRmwExj2G0ucY
	 E41WLWfmWgL5S3CVHVeFoFBUnm6KqoZGAEwHdbi/2979Bvg8iT73JQBSIq3XG1B3Rp
	 80wP2N5IwSNsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 558EE60708;
	Wed, 23 Dec 2026 21:26:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 55AC93C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3BE7D80994
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8EyKeAwC9-k3 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4DE7F809DD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Gs1XOjFP
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4DE7F809DD
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:45 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTrAxSAksFSE1gTrAxPht1; Wed, 23 Dec 2026 22:26:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061204; bh=xG1ZRVC4pdubBqRB7Jec0gbUxF6i9a5j8WUjUwxt9sk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Gs1XOjFPU6DTGalx57Vb3Ro8M6kQkce7GmgMcBumzz9mEiipm8GIcLaqLvvkZOjZw
 RE/wcDse4oo7dwCrNem2ydP5AmC/BTeSx7hS2b8julmn9SUNIIS0XMYKXvwzHZcO4a
 MQUrwWTsbymeuTHwhAwYfT2FiT3IHh6cMgepDb8Jsz7wIJnMNw+Z/LU2Ci0vMtdWyl
 VzL+nxv3Yvc9PG+gF0P6td93pMSVBRkUZ8vx2PGPHojArNf4t2kRdr+651cslrSLWC
 WfimCdU+CC42nxBk/WJZ3pPYSXumRJJL2jCvLzpLTIQRADGFbgU2vXPZ30FB0rt2Wl
 bkNSUCazDz8rg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org
In-Reply-To: <20261020210338.1175946-1-fiona.klute@gmx.de>
References: <20261020210338.1175946-1-fiona.klute@gmx.de>
Message-ID: <179806120492.1039469.12926799793583446045@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG4mTd+PSI9wbtzyJqVAtXHU4940fMK04qJIivJXpKiYVv5h3PK5ySxktiYTmhDfuGausQ1yJFu5tctp8rLprGMBoxJE91MCZ9hCAOAPa7GgmNFQ/U7r
 wj1W/P0Z2tFuzzH+yhy7QFI8hYmsXSZENeVzX1i4dPRP87pAYodjmscc2J2C0r5S1WZmn0WezUK7Fwdzq+OIgdZVc8MP8i18Tlw6J/DvuTJk+eIiu2w6BN+K
 OHX9lEhK645plZjdmdosD/DDgdvsMf06768nUGHSmzI=
Subject: Re: [Buildroot] [PATCH 1/1] support/config-fragments: set
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fiona,

> +BR2_DOWNLOAD_FORCE_CHECK_HASHES=y

I ran utils/test-pkg --prepare-only -T br-arm-basic -p zlib and also
combined br-arm-basic.config with minimal.config for a source check.
After olddefconfig the global patch directory and forced hash checking
were both set. toolchain-external-custom-source verified both the basic
and no-thread ARM archives with the new hashes. I checked the two
remaining SHA-256 values against the cached AArch64 and static ARM
archives as well.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
