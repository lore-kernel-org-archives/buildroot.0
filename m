Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A49606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Tmpotv0I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gbbGZ0GE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D013960AE4;
	Tue, 22 Dec 2026 18:55:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Af_D72R1mlSF; Tue, 22 Dec 2026 18:55:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1393B60AA8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965700;
	b=Ajlte3gDwjuNvOAt3WBUw5qHOmvb5CARjxOLqNyxHfPpRfwJG+BatO5JcHWDqcMWybWi
	 hlaqDyprEccBD+X/drzPdEV2Sjz//zT1dKkI8wsDUQCG8/9tAVrTHPjyHsynXWm0QyWzu
	 Jo2Kx2dGthwJV66tH7EtxyR35iuQCETk0K8JuIUQshYw8otDnoSMTUxCWTWF4//Fy1Odj
	 bf7GfnKqTGrhonRM5JoeCtzruvDDKbfu/Jsj72uG3nYOO7++SXarq8F56vscqkyG6IkqB
	 NkDuTfeMW+IOmvwBcBrSZtZQrz3gpeNAUG7rCHOHKg1ffiNoBKGw3SluUGwFNmVkIdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965700;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=kIm1G98jxsnqgP/tBybkRrNMql/H6co7u4kWoPjgIfs=;
	b=kqLOPpzn6ET1FQpwdkTdq/5jqjsvBfbilSyVfsQ3F4txERdbAQEzDG6V6uuB3uF/3nX4
	 Sx3v6sfgCm4yGrZOyrLaVK+SZsDiR7DLyoNLff5F9nY4vYdJv6dt6diEReBQmW0rtocWk
	 oRvxvKht9m9KOVwhQH5h91H3Tm4qWyED1Tu4/4FHJ1cASdCZep+x2X1Tb4qb4DomoVj6n
	 FdgG+XTJ7LK8BwNKthGfhN4fP1TbUJzDJEvYP20+b9KFdY/k1G+y9wZ0AlgENTDuQMIOb
	 8YHE7bgwksqv3HIZKIQN2V4nYJAeIaEoM6AzwplkF62TZIiDifMWGpYMKP65a7ECFRQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gbbGZ0GE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965700;
	bh=kIm1G98jxsnqgP/tBybkRrNMql/H6co7u4kWoPjgIfs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Tmpotv0ILXHz9bUy+fOmPojIR8KOD5hnrseWigpsK82p4UEnf+Q/UMhdjbG11/qtG
	 m/DdSaqgPyJ1XnAkqtG0tDSuS/1ljBTN71D/w4o1sdgguItkQeu85JbW8ZxykAy73c
	 BH9uYTVhbjw8clAlJckJQiPNzqQGrBFJyP6fFHRVnr/jmaOW11BE1wCt7kduJJ6qqk
	 ubSXpILZSZLaedVP4oMN/ro0OewLeoXCvxRn3/ANbUvLY0eBcs+KG6F0H/sMdvMZ2q
	 4Uata4VEnP2Bj6fDg+CS41ND0WsXGrCopq8VX4+6UnAT6FXmDZK601F4ATf2Vhoklm
	 mGTKdbtYrRzgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1393B60AA8;
	Tue, 22 Dec 2026 18:55:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3EC7B3B1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 30B7960AC1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L9pKzC2403Gd for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 32E5160ACC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gbbGZ0GE
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 32E5160ACC
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:55 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g50gxQncbW4Wdg50gxeVxY; Tue, 22 Dec 2026 19:54:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965694; bh=1s0whevAzkAkuHnBncm/k0D5VXfvYtwDzi3bnaeZHsY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=gbbGZ0GEfx5NQ250C2R9Nu19pMAxD8DGG8s7Kr/D+fdDHs9J3Z6TkI49/R+utG3W2
 N6Gk0P7R4SFet3W4EyL+IcY5qLupwU5JKGe5mzX/xT/bmkYwIESRb1/TuadytsugUQ
 lOM5hrSpN0sakmAvtgneFYoPC1bq9h8dElj2xHnL6n6k4lx6oDbwb5tEtoI70m3y6T
 dHu0lRgxt0cFwG+7sh9BGTjZu4j/55B9jZmtSIWTKwwYtPfxr8VqwrPo4eNEdUr3i3
 w/vGxeLGXgtO2bMQW10+BEFtot1xtG98ZGUlikSoGoBIC8O4v8zMNahnmJhkCm/98M
 H1sfnEy4vgwMw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: elmehdi.younes@smile.fr
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:54 +0100
Message-ID: <179796563157.3605261.9333902828937506947@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260316082455.1392636-3-elmehdi.younes@smile.fr>
References: <20260316082455.1392636-1-elmehdi.younes@smile.fr>
 <20260316082455.1392636-3-elmehdi.younes@smile.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD1HrvTkzwt5EdbPzc2PhpiG8aFAp7ZprI96z7tiCVCUey6vPHWzZVYIoxcchMgYddzdshWThmWVIi17WAKidgVlHw5MgaXfBiM/UVbIw1TGMNJDL19N
 /xIr0NELLUbyqkujtNkUklckgPwHLNsHKNFmlfjo04f4tIQi6Fo6B5olD2Kq+qJUpudvrI57gnifvX3/t3FlDTUxeEZkcXrMV/9mNLidtFJ7vLEH2agiY/CQ
 sxqY/kmgk98nRfVM+p5D8C5PZvgtXZ0bq7X7KxVoQRE=
Subject: Re: [Buildroot] [PATCH v3 3/6] package/{rust,
 rust-bin}: install rustfmt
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

Hi El Mehdi,

> +	--components=rustc,cargo,rust-std-$(RUSTC_HOST_NAME),rustfmt-preview

I tested the binary provider on master with Rust 1.100.1. The installed
rustfmt reported 1.11.0-stable and formatted a small function
successfully.

> +define HOST_RUST_INSTALL_RUSTFMT
> +	cd $(@D)/build/tmp/tarball/rustfmt/$(RUSTC_HOST_NAME)/rustfmt-$(RUST_VERSION)-$(RUSTC_HOST_NAME); \
> +		./install.sh $(HOST_RUST_INSTALL_OPTS)

Could you confirm the install path with a source-built toolchain too? I
have only tested the binary provider.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
