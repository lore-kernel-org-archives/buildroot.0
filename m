Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380FE606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C8PkTsEf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=c2NbGWtC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1044640B3E;
	Thu, 24 Dec 2026 14:04:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IwtIpwkehLgm; Thu, 24 Dec 2026 14:04:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B1D5240A89
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121042;
	b=PnvALrXnSFCdB+Uh7Dub3Gk7HaPzDC+04iYa4Jj3Uolv6EexlK7F3XRdgw0disx0dzE3
	 lljwzauqtZmQhTpbqwRmIEm8O4EH1wqaQt+cBp4gb4Ur1dsrgC7MzEKEgE4X3hvp4vQik
	 fYyFDegFaZHPk3yhr/1erIW59SAB7kgeASE9jN+QIVpI3W1T2rBbpsca1EkjSkQ/YLrZC
	 6pXe3jXcNfvmpCRIBXoQw/AVy/EporSawSuV9JeTt0b6ZFtJp2PSabYOZNKXtdkuGlfsA
	 1NaoFeVzxB8iirN2jWy1RyV45dRkYLsFNSWyaOuBAv8p9kbTrFWLiJQn1t95RDcuvfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121042;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ZK0+9kiPjwuNtIkaCx7rjNP8BfLeiKhep3zu0fTUzwk=;
	b=Z2UnVSuUjvDg9IltqKj8HnsGJU6gg5jZhC0RESbT5WNkEtJ+Q6rMVwT4c/qXyQwahvYQ
	 btRhvn+RJWbp8Sr7uNYK2Hy0dB4hHwFWKpVfu+7ihikzXIXbHdTE2F5Ivp9F9xrr+y9Yi
	 ujw/EvsPpCnGN0A4vwQYgLo5YVn1BMp0wz2hWHGe+NhGbfC5mz5ipsEDMRjMkdTgD92Su
	 4XVU2z/rsVs3vHh8cVA03/UFIL8kVe1sJJPQHgrqvC1SNaS3s3QvvMG2FwyutRnPtorML
	 W9OKTl1DeIdb3e31ZFCjhXAwVKXf/NWK3OPye4y1sFDhmA4m/dRsPvAD69GJHoesOMg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=c2NbGWtC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121042;
	bh=ZK0+9kiPjwuNtIkaCx7rjNP8BfLeiKhep3zu0fTUzwk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C8PkTsEfvXYVmSz6U0pucgiFaRcAXXK/wnyP5zfIlyLKZs5AY6LnzE9LhwBY2INzk
	 pFXKup9mUIHlcGCOgpsaRJLrx703E9Nhrdhuolvx3aFIFmt0ard+ijgw2hTyWwW7HB
	 6rU/WRrhpz7k+M5Nga1jFv1r3Uf+K/PoJhDaRvodODgZFEbBiVtnzYWinvPv3nlhs3
	 zDDN2D6kb3qQuC+FXQY560NGNGUOMEAvnldugEIGA7hv2gdRu7v0hV7Q13A9SQcxFv
	 250G8vLtvK1efivaRco8UjOIr1yTvwPD/hieSGpWbGPYdzHTDg+adbTClDlc0ifUZ4
	 kSVxwcGhMVVpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1D5240A89;
	Thu, 24 Dec 2026 14:04:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 86904DA4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 78CCB40689
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M3CNg-HVEVLP for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:03:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4FBA740670
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=c2NbGWtC
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4FBA740670
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:53 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQ6xQ44uFTWRgjQ7xAqyT; Thu, 24 Dec 2026 15:03:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121032; bh=XfTmQdySblnpgP8fEauTqVx0S0GuaOUXmJq9APDibiA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=c2NbGWtCAbZ8ovR/9TEwAVQh4onn2ScD24q/sjqNR4uFYlM/1Psv9/Q14ZMP2g9LT
 IdzEvzcu3pWdGt+TC1TQlLFHYEd4qqtWiTwl0Fg7lHbZSU4Rdu/LlxbWhcjuTVufvr
 xa0VVauocold0kOpcZ5TkbAoWB/ccIVB/zburiY8y/ZLlYQ6Kwat9eqvob+MuH/AVi
 miq00q7GAZq8KKHLjG/y+4NRzgCAr2JzA6brhqjzDW4oY7Z6qX7R8glsc2gSyW8aH3
 AtR9cipzYjYr0WB3RHrL3xilQFKfgJ8cByYCWa7oGvlFurgPYoGwJpPVeSLPj1zSpl
 KfqB9KgSzGybg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20241021132634.2435063-4-kory.maincent@bootlin.com>
References: <20241021132634.2435063-1-kory.maincent@bootlin.com>
 <20241021132634.2435063-4-kory.maincent@bootlin.com>
Message-ID: <179812103196.3799525.290528837111566900@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:03:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKFMCKcStuR6LpMRUsuRm11tLWMKay3E+NVZuUDdk616EJrCM3MllUdozim2etl2krSpfcO7fCrW+hd6Zm6bBX+Z2PUJQQIIA7l2nVT8xMdpgYUM+XVJ
 byit7cYKmJuROA6esaXk1Waj3Jp84Xh+MULhE4bmw9HyOuuaPAWxmE1/A1LloDy+2fHMgmd2znz4vqhUJCbwTMeKio9sgv+RweLKLy3+BKvrTRq4XT8oiVGO
 fGJni4vgbHXAXQYazDEZJXT690gQm2g/8s7kupKqgwU=
Subject: Re: [Buildroot] [PATCH v7 3/3] boot: Add support for
 TrustedFirmware-M package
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kory,

> +config BR2_TARGET_TF_M_PLATFORM
> +	string "TF-M platform path"

Enabling TF-M alone left this string empty. The pinned source expects
the platform directory to provide cpuarch.cmake. Inside the existing
BR_BUILDING check in tf-m.mk I tested the following guard, which can be
added when applying.

    ifeq ($(call qstrip,$(BR2_TARGET_TF_M_PLATFORM)),)
    $(error Please set BR2_TARGET_TF_M_PLATFORM)
    endif

With an empty platform tf-m-patch now stops immediately. With
arm/mps2/an521 it passes. I checked the downloads and patch step for
TF-M and its four dependencies, without building the firmware.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
