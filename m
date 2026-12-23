Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF886606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iCdjlwes;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QmK2EVI+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E99B810DE;
	Wed, 23 Dec 2026 22:58:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MJkGicm0UgWS; Wed, 23 Dec 2026 22:58:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A625881094
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066727;
	b=YYmmuHLz00hOIOKfEZy4eE2HuvZaExTOapBgQ7HTYNf8dMPqdHvl1mMyWDp01vA05xWK
	 RUS+PS/KeSYsQdIKvNi8RvO4WponNz+rSnv1CaMT/Xtt7T1y0y7NrRyY0193ERiJHENeT
	 iUP0Mj20RdpnaFeKFN1cRmy5z+WA7zocyafJsexXgzPK3dG2GQRfo6mZWcMvcANcnvJcB
	 plr9p7J04Ewj9x69yDsBClScUjPR/hp5OW3JhJF3tyFwMHVWWD5i6Y+yWfr+MSsja46P6
	 kTzDTXKy9MLKcA5RSE+EDRe9wnngP4B8FViSGGWb6X60RKz3CAQNkOHSXhi1pm+1i4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066727;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=X2rtyS1EyORb8jEPq3Pc5debYWJR4DY9cSXI9YhdRD0=;
	b=IuVX7eKZGZHKo9PClZTG/yF3YC5pWDicB9x5UOcDdb1P0ofk0HXv0BXtSDW7Q1umH0sU
	 Gz1CWAMZ4OWOAHHQInrawccCYto7it2AJGnkrLAbUKqHhqQ6MlRhhrR5NyIixpu3ZAokV
	 lbaAG/xoYuI9MFOwx22THT7iYxCwP12tX/rWQQXnSAenX7M0IQqkVjlDL9XPSuzAn3Jjm
	 hMqxXGn+woVE9vxrujoLtSh3mJ/2Y8CAXr9v81JxtfHxfGVrgojdU9+LV9z00AsMIAAP+
	 pRIqDWnqCgRPjka5bi6XklSf2FtJJe2k+88TAwVfzetAGSCjWbyu5zp6Hqwvnc5kknw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066727;
	bh=X2rtyS1EyORb8jEPq3Pc5debYWJR4DY9cSXI9YhdRD0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iCdjlwesRiP14yi2xr33q3gO12EtDnRr3zdKP4W5EyNCWOuMa0fUPCYw/L/EnN9Wp
	 UD17S3YOFr9t+tQ2JlaqoN27EPVUP7XUmrvlxmQX+yfg/N1UYygv1GmON7bTBXsNGx
	 0/qYPjSVqxSjAoEYSO23Qyxo0GbRIuLEmZJPFU7x7obG2v4u57WoWVl95tIdJ/qGIz
	 5sSW+f+bfKXCKo5Ut3Jc6Gn7JO6Gre2k4hSwwoRSEZxc/G6sL7EyIasuxwczrfCXKP
	 W/wIFGvlrohQRhgjAsdGeXGOKauVk1q3PiKV6aGc+/5nf1cUqrMSfrqfoXLdrB90KC
	 ZrD0hjFmVsI8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A625881094;
	Wed, 23 Dec 2026 22:58:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 775956C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5D38B40C24
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ELzqAJO5dC3c for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8030640C36
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QmK2EVI+
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8030640C36
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:44 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIBxShthFSE1gVICxPwiS; Wed, 23 Dec 2026 23:58:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066724; bh=0+MOvk1C8wXHfdKAik5rb7znd2K0bzeHvfZwQyugukY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=QmK2EVI+ZKEhEsNr9ozOQ740dI9T9bcljGi7B3zxmloVxGZm2pDCUuhmWHA7HVqlI
 3IlferpWgSGOObs1wJELa2ksPhR6eNnN6zAmvYYMJvaNHK9R/si9PXfFkT8nCTKB58
 zGqXJBcXJqmC3IKemSlm9Su5ix/j04BRtHVbsdNJVDeKEBr3wnXmro5R8+ECD10Ihx
 IPnejfABqshBa4K17I2y4gWmPqFfEfg9tYJaNNB6WDL2Nd+cPUrST7Ri1jsv2j9k8Z
 pOkia02loY0k8LLYKx1u4xwglI5XaFIcArFgfdVbIokiTCxAJFFFeXXKHUnK8R4j/2
 7GI/HFmrEebtg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Charlie Jenkins <charlie@rivosinc.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250415-fix_external_toolchains-v3-1-81609e84100a@rivosinc.com>
References: <20250415-fix_external_toolchains-v3-1-81609e84100a@rivosinc.com>
Message-ID: <179806672406.962175.12544240120942246311@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfL74rfRdoQB/dl8/VK+RdbsBzJUjR7EOYFwPprzBFXA4ZtGVjsdPRLSZjucvQK8F5kL5TVXEsHulsQkXCccAmSPr9haOfWkpNJLpNOw6X7ikVz5Z3/n4
 jaysxK7dxmsW+rn6VKs5HHSK8Y2lEYX0lfGTG4Cr7HamguZI1YwqtKYs2y/T4PDYKJ0EdmNdgQRhqViopmZaKHXrJZS/M9K9+HaiF5RAV5gcg6wggPip+973
 ot/UtG9TJv9Mc0zgwO4VreY99TrkIc3fXRmjJ7f2lFg=
Subject: Re: [Buildroot] [PATCH v3] toolchain-external: Fix external
 toolchains when BR2_ROOTFS_MERGED_USR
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

Hi Charlie,

> +		if [ "$$i" = "usr" ] && [ "$(BR2_ROOTFS_MERGED_USR)" != "y" ]; then \
>  			rsync -au --chmod=u=rwX,go=rX --exclude 'locale/' \

I exercised copy_toolchain_sysroot with a fixture containing usr/lib,
usr/lib64 and usr/sbin, with usr/sbin pointing to bin in staging. Your
change picked up the extra lib64 file, but also turned the staging
usr/sbin symlink into a directory. Master preserved the link. Could you
keep the /sbin exclusion and handle the extra library directory
separately? Please also refer to the staging sysroot in the commit
message.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
