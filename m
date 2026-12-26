Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B00606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y+RsAzwA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mqci2stR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BED3C40980;
	Sat, 26 Dec 2026 14:06:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id quF8IHCQu_qc; Sat, 26 Dec 2026 14:06:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C9C4840A74
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293998;
	b=Q/FVrivEkZKnySZjUozJCUquY3wMfyj4rqgHiQldxzYBwQkKB0wyi8eqUsP3p+xzqKCs
	 dqLv//a0s7ia+V4asFfXG+d9Sz1/NqT+ff13ApBGnvSzVg8WI0CyJvv3dDzG3DR2+tbx5
	 Nyku4MegKyi9qE9S2Xut3YhbMmi2IEQFzsTg399iBX4umFu9czvDn15Z27OOSumE7Ofh4
	 qGyiPvNoS1rRzqHxraNwl2wWPJtm0ogAPRcYojPbQhxczKrACaTipiU0QRzRH5xvQeIwd
	 pSqNVVqm81btVvRYpnKs/wyq/XvYR0gxCgZZ8a4ToaLXLc3QXJ0VXZTmXS+MHkx7H4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293998;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ZefQ/8Z4aE4bmcXLKDlwNdK6Yrct8zPS9HzoeSldPGA=;
	b=HBN1vITLKkKA3qakBt8QxCkA1qvZ8B2IxFNhuNDPyvo11SAjT54N5H3G92HVAMqb/Ws6
	 srUMreRGN00w5r4ulr+lsXjapxuEcku0Mk+AoQDYsHepxsZMI1ewfnucUdrhB5dzP9NDv
	 /kI1fvZP30sGKL2hA5wr6CKr9+Lged6H3WCwAs+6pJAK3p7w53/NjyCPsVKD+GSUEKWnU
	 +F8l0xppaylUVFHBtgq4b5ymqL5qdrFtCVznizZCKOQgtvCvRXvqzM2GyDHrJaEsLGIiV
	 JhH3A0ygh4ia9ITtLfNusrnjQVhvEemh1xrH/pdNwVH5RpodXd4HH6XTsjdRvha0apQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293998;
	bh=ZefQ/8Z4aE4bmcXLKDlwNdK6Yrct8zPS9HzoeSldPGA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y+RsAzwA9+1L3WV5n06fyk0c/iKh3ZMQq05uMzZiodAanZQsCZrSF9G43m6j9PG5K
	 WwuI7Y0/BU7GRW3lW7YRv0lA7q/+kffNgveD8/frA+DI1GR1Y9gfPuTyxMskuTeXza
	 jfptSQDSsIkf+zCwREqHVaFi9FJTbTkBPf8R+w3DXre5xpJoHW7avpTx4R+Krm3Bjd
	 3A7J3k7xjPJc20AIQGjPAUGf5E4TQY6Tk+ppEigtB8GrpiBF7wg86B8d0MWDl4XQLj
	 eUu8KINx9TZi25LJDsG5Its9cxTEMPWnAllHypjk75ySeK+5RstWPzAGtHKfpr73BJ
	 u5RoRlIeHiJtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C9C4840A74;
	Sat, 26 Dec 2026 14:06:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 31B5D1A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 228A360606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xtb4uCsfRyEi for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3F77C60602
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=mqci2stR
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3F77C60602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:33 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSPkx7WkVct6mhSPoxIJXs; Sat, 26 Dec 2026 15:06:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293992; bh=LQSkbxhU/kKo2v26OiUemPMM9RUX2mLa1kcWcuGiU+A=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=mqci2stRftBIUg5J5Hjmci1X3cSsh/Bor4RPoUfKsm6Uptn/qKXgeqxEOMb0NwuzV
 Ps0FZclaxch2rcW22O8zbXW6Pr6gVR9fDNIkEvZ7TGDnGcJHxNO6lwx8zhbuJ9hxZx
 Atg7fjY9gla7IO+ypYKyA6B2M5Q+H7s46HZl8MTbwRccRwyivLUv473CRa6P11Gocj
 uT84i1FN0jvRgAaSMn/Jz4C8TWURSGJ7QQGI62tSC4Sl1RV82hkoi2BCYjPwlvEHTB
 EqAFHN0i95kMKZqxxd5bDZdBKG0qEP6qlskIwnOFtLgqbGE8awBC7tvtpFaWUm3CbW
 tXVWW1icHCmZw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-14-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-14-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:32 +0100
Message-ID: <179829399284.3112765.7315120220368178349@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHRc+OUea+NdHZluOMaCWyMllFohwQIeZoczBZdZlxMLeiE9Ph7NvoDiUzJguFQNMsjSztopmDCVEEBKxE+TsX/ZerzEGo1weBU0DwkfsSy806WSI3n4
 L5fGZeyOnuz2XB7IadRCSRbthIz6K+tmhsILWX/Kxbsvxe7Y5KSTVe8bMHVNuSBDehdsEJKIkPHWnwb1WLUrl3o27ieeOoB2CXhiTM0AvPM0wMD3y4x8tTSf
 dLEL/ZR8fjhDB6yv+zibhSWPOI2MIXc/v1RcW8qNwSOTwln/RTcsNnkGGlDWb3Xr
Subject: Re: [Buildroot] [PATCH v2 13/23] infra: host packages inherit the
 target extra downloads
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

Hi Florian,

> +ifndef $(2)_EXTRA_DOWNLOADS

I checked host-perl with this change. Its download list now includes
perl-cross, which the new extraction hook needs. Can we document how a
host package opts out? In GNU make, ifndef is also true for an
explicitly empty makefile assignment. Would an origin check for
undefined be preferable here?

On 10/23 (packages: sync host and target patch hooks)

> +HOST_ICU_POST_PATCH_HOOKS += ICU_COPY_CUSTOM_DATA

I used a small marker file as ICU_CUSTOM_DATA_PATH and ran both ICU
patch targets. Before the change it appeared only under
icu-78.2/source/data/in. Afterwards it also appeared under
host-icu-78.2/source/data/in. Is the intention that native tools use the
target's reduced data too? I checked the copy, not how the tools use it.

On 17/23 (package/perl: apply the perl-cross even for the host variant)

> +HOST_PERL_POST_EXTRACT_HOOKS += PERL_CROSS_EXTRACT

I ran host-perl-patch on 5.44.0. The host download list includes
perl-cross 1.6.5 and the relocated patch applies to
cnf/configure_args.sh. The native build still calls ./Configure with a
capital C. Is the extra host download needed before host and target
actually share a source tree?

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
