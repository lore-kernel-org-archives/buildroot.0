Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6698606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pZABBEIL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UJLEuDI9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 90B3B40BD1;
	Wed, 23 Dec 2026 21:50:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CLWOgnsBnHD0; Wed, 23 Dec 2026 21:50:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AD03A40BC0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062642;
	b=ls3QAiujmfHqXwq3dMg5TMfQ02Bo/GtkisXKySL+rfsolP1Zu0AVDHyftDK/1YK0UXpA
	 leJ7JPQnd6a+1lBA5lYpRset3YFXhePIvIuVwULspdEqiYGzqoDiSYz53PzwFwlpEZNYp
	 N3ygH+WluDrGSA2Xa+0t+K7Ee4eNsvPk73rC9qfJ4wOc4NgHu1u22zcCLxqOOi0WypRV3
	 R4nGqPjPu1SvZROdQ4fOQxSZh/Wl8p3qh3o48RkR86E+ZVy653BcEkUOtgcLx0aT8G0aT
	 +lA73QBunbWRkjv9jkrDmvBbjaEK+dU0Pgqv+q4B6NQqpngdyJFar7/VRnjUY7gcmmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062642;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=iL6/GQU2f1r2wt4RZ9ltZYM3l3SLM+Ko95cxHj7RNZY=;
	b=n6m1otEQCzCW6H1Y6wuiLVrtkDUkTAgNPe/cosBy1PEkWPdjPopCBH7FucppjVAJv2Tu
	 Djh8/tOJ4JO5evH1Owyo2flZhFAQniXLd8M9Bx9SZbkeoM24aNtYYIjQdr2QPMNnqY8jh
	 NmKa2QcNnXRSmEZ5A56eznQ/eNDOhLHFqTaXNjU1p5Ps3ilYn8XYFJ7BtYHcMJ+OaG4hy
	 ma4YY9TXqptUwX3Fw4e0x285NIJDbca9LlBVs/zgN3X1oWMJI110bNZ+Dk/dp7Bb0YMoT
	 XBNiRKlUjan9CYgIoJY8TY56vfmhUQ40iMqiFoNp1N2IBAJzTpZbBLKKB4ivaf3GMvw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062642;
	bh=iL6/GQU2f1r2wt4RZ9ltZYM3l3SLM+Ko95cxHj7RNZY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pZABBEILXdoUlNf6aAoezVuTYE9EOfxDF8e//V5/WGG0StX7TMPdxMrgWtAm2OENp
	 Qi5BdIzxEVhafwUI4q4YnjY6MX9gyILWR38TBwPA+v74A8ag06iU+FB0XcwspFA7OU
	 Ftd6nEMGnCOkfW0YYpGLdoiN0WWfrsDFUJt4i2eBBUp+Co7N2jqQOMIwmKRPoJa4IA
	 A2rkz7gtXFaUNdYS4Z9F6cVIekTC3S5nnzzaKWCjyehBHektGn59xSWh+dpPfGzLxT
	 Ge8LnGkLpANdTY/BWKd+i25ekbAMZY1wVMavMwBL9r2H4G5u2wtg3T0mMkfHhnTKOl
	 qvPCLg8x6m1LA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD03A40BC0;
	Wed, 23 Dec 2026 21:50:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5553F2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3B6A7400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IrDWzDsRPeGL for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:50:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 55A784008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UJLEuDI9
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 55A784008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:38 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUEHxpecmkTaPgUEHxQkVP; Wed, 23 Dec 2026 22:50:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062638; bh=RnhyTNxMCn99RhJEts0HL7eMJKUEuikSVfNZlTZV9SE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=UJLEuDI9O9GxPTFiZJ/7FzOu69VpMT3of496aShOD61Z3ujng2XaQsJUoRfSmCJ/m
 TqQl3aF13437w8gdI1LRR5Df4b363xMxyzvcEKc1ah5THoNmufQMODGIr0h4xg7OYj
 6edUkB9TeRactXNO1w9GzPv4sTky5EbcU095ScBlx0/UpmrwIqu1yaVEQfbq2dt915
 fjAdZ9ShgJ87/RzGEATS8iZli4uclC4UFGdogNggKwwzB76RlnhHnGoUVx9sE2YRcI
 kBsZYvZjp80IUgTesw3AjQKycHrtY5pOhIOfoVo7nRwP3Ebs94R4FWfAkbj2mwgqGR
 Y2INTaZ1mpi6w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Luc BEAUFILS <luc.beaufils@savoirfairelinux.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250307153854.2597393-3-luc.beaufils@savoirfairelinux.com>
References: <20250307153854.2597393-1-luc.beaufils@savoirfairelinux.com>
 <20250307153854.2597393-3-luc.beaufils@savoirfairelinux.com>
Message-ID: <179806263795.1821916.11799734612620450830@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:50:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFWv1ye94IuCjUE10Fn/QSKSrH+dJp44wJ0dNFEWnFlHDkXkRUNNclcHB3Xz0cCqhktslXnT3+qCBUsau3lybJo4/W4sKQSKQFgDF4NoV2mogywm/E1Y
 Rm+ZvY99nxpmFmnjmDbgEMnfS1Mt8w+p9orNtaARpfUZl2h8G3syhS1mNW4IFYSf36BXmk+/Br2IC9k3anSb3Be9OzgBOuowRSbDwEl/cKoQ0K+4nERm+mfp
 RzMhOHRAkWf369A3FKRDayCsIc26hoUwqNz/a6+2/fBV02hVliWDxt73zdf8QI2l
Subject: Re: [Buildroot] [PATCH v3 2/2] package/imx-cst: add new package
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

Hi Luc,

> +define HOST_IMX_CST_INSTALL_CMDS
> +	$(INSTALL) -D -m 755 $(@D)/code/obj.$(HOST_IMX_CST_OSTYPE)/cst $(HOST_DIR)/bin/cst
> +	$(INSTALL) -D -m 755 $(@D)/code/obj.$(HOST_IMX_CST_OSTYPE)/srktool $(HOST_DIR)/bin/srktool
> +	$(INSTALL) -D -m 755 $(@D)/add-ons/hab_csf_parser/csf_parser $(HOST_DIR)/bin/csf_parser

I built host-imx-cst for an ARMv7 configuration on an x86-64 host. The
LICENSE.bsd3 hash matched, all three tools were installed in host/bin
and cst -v reported 3.4.0 with OpenSSL 3.5.10. My test covered the build
and version check only.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
