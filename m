Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D34606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VjiH3NvN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7AC140BAA;
	Wed, 23 Dec 2026 21:35:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YqegLIznfRw8; Wed, 23 Dec 2026 21:35:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 060F340B7C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061756;
	b=Ohph6IWCIlb7/DhNMmwwItCP77kIgCEwEmRf5DX0TVN9uSEOGX4lDmasfe0Bp4qYBTXW
	 +C7YotL0XHP7kFaFlPZr236wUYml5coVy4ins4v2MPs+5/VFBYPbGC9m2gUl/wqU7Fd/f
	 RXh4ivE9od9MTmOOEfhfs7tD905CcMKtBWKpYG3suHCrfbJ5OIrmJnCeb+7KOetKihkaN
	 0YgBNpBUPw0Zkyo/qdA3cLATFPBZ4A4tlYS4PQBJ625AQJXt/DlfI35+XoGJerS7DcJES
	 XPBP/jps79ZeLpSdDbY0oAnD0Inp+bJb3yZcXCmmx224JHwg5s1Qe3s4+D/ubW6jhrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5kDeCdn+6GPN4Ek+N3kgw9IAUB0ifqHA1gDaqKhWXLQ=;
	b=idb1wCZ58csW18pi1RRiTUuSfKC9GEzCtVzItWVyapqCTI9/Qdrg/OeEl8/yqUcKKhy2
	 DrzeCRBcEbKpVWdA4NRq/VuBlFVgdxp1R6jItErUXGlYtAh/Eebtzyw5Dj9mOVUr8BFg1
	 ZStMbgS+CyEseeCiB1dWkQuRiOCRMD59HJjb94a98ypUwBQWPbUxH8+ozSc9md5srL2hS
	 2R4/6FN411BSWOtWTk/DnvaF/yEKS9+OelBVvrABq1rePz6mHnpGRvPiVaa73Xajp1cJB
	 A/RmEcFLsDoRJYW9OHhh1zqeD3ky8EN1kG4Bkt+6ozsFt96vLArNQcedaH0OtVubMpg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061756;
	bh=5kDeCdn+6GPN4Ek+N3kgw9IAUB0ifqHA1gDaqKhWXLQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VjiH3NvNZII7cDizkAGHz+gJUd4wzMWpIIZLTxY1uIe9Wb9w9J3GmjBy+ZOj4IkPz
	 YeB9Hs8COf4II1MOxmAfsd+IN/OvmxLjN9a+Q0AlRB8C1i0vHej49lXunFZluIstKU
	 7sXSPG3vC2CSMdSLPVR6t/NLftgkQWX9eby0uTkYZZLm9LVmVBOT+L98QHQC35YwGU
	 09YQij1Jkl2+ZVRq07/LlZHOIJISOlAwT2j6qWNAm0IVUFj6d0tciozWHLp1DD6l7W
	 UAMbo31vsNUso/VJ1D3eoWzkht19tOSJHrKQlAEiq8fGyW7nFr5dGOmvQ5CjAdDJkx
	 F4/0ZTIl8T+NA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 060F340B7C;
	Wed, 23 Dec 2026 21:35:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 15E5B3C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:35:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 079168109A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:35:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a3cfy8N4R1hF for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:35:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6E13781098
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6E13781098
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:35:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 7C4721A1BCE;
 Wed, 23 Dec 2026 21:35:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 421546088F;
 Wed, 23 Dec 2026 21:35:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1630F103C0F75; Wed, 23 Dec 2026 22:35:43 +0100 (CET)
Date: Wed, 23 Dec 2026 22:35:42 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: francois.perrad@gadz.org, buildroot@buildroot.org
Message-ID: <ayw-hox5eD80h7vw@windsurf>
References: <20260612082022.268330-1-francois.perrad@gadz.org>
 <179801602318.3730859.16652624675511872565@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179801602318.3730859.16652624675511872565@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/lsb-release-minimal: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 09:56:39AM +0100, Giulio Benetti wrote:

> > +LSB_RELEASE_MINIMAL_SOURCE = v$(LSB_RELEASE_MINIMAL_VERSION).tar.gz
> 
> Could you also use a package-specific archive name to avoid a generic
> v12.1.tar.gz on a shared source mirror?

Unfortunately, I don't think it's possible. The URL is
https://codeberg.org/gioele/lsb-release-minimal/archive/v12.1.tar.gz
so there's not much that can be done about the filename.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
