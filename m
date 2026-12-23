Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC40606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Qvf+3/YW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=N6eQwD3D
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 73B76810EA;
	Wed, 23 Dec 2026 23:00:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gk7BdVKgIY8C; Wed, 23 Dec 2026 23:00:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A4312810FD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066841;
	b=WJaegbwp6NYMEp4TZmxodwYGUbAGFKns9s7+Zo9dc7vtF6kENGdyn+LgDWbaSV2yhjxo
	 ocw1A88AZM8aEQygMG4uJshZnzWvgzatOBOcq+AUvu/oSBKlAtBY5jBnGqo8YbVjQ3OvG
	 qe8YvgH9Ers9/lQTVHqN6sg2hs7kL2dHxPsoJXlnETEU0+HX6toQKMFdj5Js7zWZ0hqSx
	 jRuPehXPEQJgzcdssRL4yuJFHxlO9qvO11uWd76X0k9D4VtgjAiEQ+SrdnZRDOrEbkC/z
	 D3OjdfOfWb5FGDufRiH8ZNDfv49Yw1GNl45Aw0IidR1R1dT9GvW0mADEhWW1I0Kl59A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066841;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=yQg7ThSBjtIQWDJZmZO7R29sUjH6wyh5OgQpvDVcZJI=;
	b=sv3swJHzB0F/oHpvhe/T0AzkmQsWxEtPxGj3jqM0WZ6FRH43O+zi0KskjYrb5yjF+Ydu
	 JJyM4rHoz0PG8EnUVgakX/SYHCJbfCp+VRiHxhK7+Ay6GBIfewhSa2EM7cXoyzG5L3kgb
	 fT1qDd+5RIhroGL1TE7OsckZwabSmb3/Ce5goscWShu6cEAm54wRO+oeCvf73Jq+Lnqav
	 EiXkZngzFMZJ2fbPpH7534mASKpvmQT+MWeeebhI1BU1VsO76vx/SMMwH2mYuc5pF+/99
	 8M74EkjKULDNcnMbWMWOX9KhqyqFbe4olbyaYFwVbE27mnNbA+0U5+gqmrfH3bhJ15w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066841;
	bh=yQg7ThSBjtIQWDJZmZO7R29sUjH6wyh5OgQpvDVcZJI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qvf+3/YWVcyGqw9tLB2jgpwtr3hpFm0FQ2F6WN8rJUTUdaDb0j1vz1pRNgmBSp97q
	 lCQnu/TRN2U2xvVXkc34ERFl8dPBMhXSZ7jWNmYvZ0qlNhqo4qxUcqq37SgqRAMsxi
	 sqm+RWL2m65OunPjgRd8K/A68CRp47iLS0Cb1NwQKjPqdNc0Qqixxy1I36BaZjGJW/
	 S/UsEsqLm4+q3RCdNj4cVHoWqSs+cByZUjMAw7SzVr1UK8WzisMSgQCsZcmC1nYVRu
	 VLY4i4/w1f5ihWI4xD2Yt5EOdMmRBnM7P5RM1uJJ3oHwHHvwX/zp3w8j80ChODM3EI
	 VWZ8zEM7Yrw5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A4312810FD;
	Wed, 23 Dec 2026 23:00:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A3AAB6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A160740C70
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iNAJUVgIu4T0 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:00:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B9CA840C82
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=N6eQwD3D
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B9CA840C82
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:39 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVK3xSigJFSE1gVK3xPxBX; Thu, 24 Dec 2026 00:00:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066839; bh=rC+CgX51iFdiD23wGipMFID1BVuBMkfR82pE3SSlKjk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=N6eQwD3DlYI83cSHBEnGseChNX9ALVqRPJHx62vVqIwQGZEXcOOkY+CKuiI+zzFSp
 QbWEtXRd8+WD6V6OPsKuHXT8LGeWo+WLCO4zLlwcT/SyjlR3N20HN/oxFPILwjjYPA
 G4Zit5sUHPMOGUkL2cRZwjMe0PNRSw8ntcl7XPPuw8FBb1Z8h5ZMRwC4BtyaLWw6Wh
 DfWJjzKEPWtF7Gdxgej3k4Xo5yKV6R+1tyXLsLUVLOqEBC2iHmUKKRTdMByZZjyENS
 JSGZI7i3j57kT3tIemcJt/+KvHwJMNZMF3zxSTlR1QbJeG1A3Qb2ll+Ao7PUp14L7b
 g+Ynm26pO23Ew==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Joseph Zikusooka (ZIK)" <josephzik@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250903113307.100754-1-zik@jambula.net>
References: <20250903113307.100754-1-zik@jambula.net>
Message-ID: <179806683935.1224430.10682927614958740795@benettiengineering.com>
Date: Thu, 24 Dec 2026 00:00:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD3zeoRXQseQJI6aaOPMHUTUFfZDUTQFHYzqmjSDv+9M7uQecuW6iYbX6/2zfjTNrAvfNo2LVS8v6LjD+VVRVuQ73hBfIlo59zfQon1Jr26U46CVokyj
 NMcguwDPrn/29ww6C98Jbm1p7RVLyMz74GvGDgiIjBnDj4nG+A8I5udI0U/ixVUryf4E8EjNoiZS63f/59jWpUy/g7Ng9Z/6YIO5u6SGH08pkN9FX+lfMMNC
 hZsbsTHqDXIwpEsxWukDJkbB5BGl1r+YApO87NVZs0E=
Subject: Re: [Buildroot] [PATCH] package/kea: new package for ISC Kea DHCP
 server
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

Hi Joseph,

> +config BR2_PACKAGE_KEA
> +	bool "kea"

I added BR2_PACKAGE_KEA=y to an x86-64 glibc configuration and it
disappeared after olddefconfig. Please source package/kea/Config.in from
the networking menu in package/Config.in. Running kea-source directly
passed the tarball hash, but that bypasses the menu.

> +KEA_SOURCE = kea-$(KEA_VERSION).tar.gz

utils/check-package flags this as the default source name. Please drop
the assignment.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
