Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719E3606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ELBNeMSl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bEyRsVj9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E71D40C24;
	Wed, 23 Dec 2026 22:59:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Q5_vjEfszhn; Wed, 23 Dec 2026 22:59:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E924740C81
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066770;
	b=rMVMI3vzjb7KivatY/6GXYTxq8YKyLK2YSs/xDWv/37ahWzWjuRLnkxqCCisQ9qmo5Uo
	 FzIFNEjimLTPo5g/M9IMR03fOecspsxUhTKAT9iznFJNm2TMSsiAtSEYbYIOTyGKY9ycW
	 t3OlDOgSCIZSvFqmJboFwUiiBUra9E7wH3sjCzkFgknWl6e5WMEr4+4hHCCALD/2PDCD6
	 XIkrc/BJTBFIEJZkslqkZt2Uau8L14gP6LYiwZ+iMa2T+I+1TENfou2qnoE6UzEJeJiuI
	 0EEq94t8KlvlaA0yUlwsFjs0SpjgHtWo4Kox7eC7BLPwsxx0jHvcLDkK/epuc3J/bOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066770;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=x5UIW6gO8QyLhNLxhZuCx8OMFT5mSHqbjbjY7qTANM4=;
	b=MyGmx03HpPUGjs+iqtVDDKaqXHZ97og4UWRSR1ceh8rzV4AhaGRTbGb3bCC1eSFuBED6
	 cVs5zFqMt58jHHy3gBrU6E929oMhwDIfdYQytavwopzqeK+TADPMBssPnHwCFUUgUBgVV
	 M1i5fotwz6eUvOi8OU9a45B+W+F3FCmOxesZv4z6FehmDp/unpS8OgfZJBF+O2HNCxgdg
	 yAmlC0hwmhg4pvU4xLP94oyP9EVI6RBrgjiT/V4FDg+GFukgI8Zk/IPaSGq1v6qrKoxKP
	 k2kcIhYn5knRnzyYqBtCi6Svtw0xbZm8WVL6zB+40arUHa/3L6QqLR2xgaU26a3WR5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bEyRsVj9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066770;
	bh=x5UIW6gO8QyLhNLxhZuCx8OMFT5mSHqbjbjY7qTANM4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ELBNeMSlYFsfm9ky1FLI/U5WqrXGPsChTY6Klr/hkdaMVtj//k6ZqNGOCvNMpMWMG
	 Q3+ac+AiJWaOOiL2UuOO7/J05vqebm0QtJ3ro05Yt6bBvhgnPd++rV7UEx/ZqTyVuO
	 mW1FeGpCeBpl27sqyjIzQcS/WrkVXo7+EyZlWw/7ne1lWcKxdQABNXNhqiV/VjsuDZ
	 ue+FSfIN9Kb4QheMKH+boArLw+QjfkXkZZwhJ6wr3A8vXWixy+Uradve0tFnx01u+K
	 MgTWAlVjh+D9DPnm2lT/lv33/xs5g99evTs2XzWn5fZQIPzZsbkfIdgb3H3vKOW8un
	 RA/Qjll+pIRVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E924740C81;
	Wed, 23 Dec 2026 22:59:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 240CC3F9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 09E1940C56
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hkyFEJ4D-i9S for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2919D40C36
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bEyRsVj9
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2919D40C36
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:26 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIsxSi6gFSE1gVIsxPwpd; Wed, 23 Dec 2026 23:59:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066766; bh=V2IGn4Y0ZUEJscFWkSokE8e9wNf8nklR8mvXHuvgIt0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=bEyRsVj9ck9f2lL8+MNfLvQXLdElS2GxhNATHKwD+PLyrLx3oE/zCyddqRDL45YHy
 9ohalOhGe450Q/ALzsryDdGez0m4r8IMBelOEz/SSyaF9jpS232yNgaiW9hntpetTG
 dZng4j1wttBzEGrYaODUGUcCMsQpKdkp9b6svdAcbYI40CEG7ckOPaSCHTAIwr73I4
 STOkYFLARVgengpSK4ui9R8BRn0snDBYcokQcXjkzzDAb23TG8t9LlyPYqNxYAWMjk
 mAfxzteo+A6uSlcBk5tbVHxFK3DexrRzZErtVL15+EtZGDvfNO1svnAe4rAR8ez2SS
 3V/BgNoXI1tjw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250528-fix_license_toolchain-v1-4-34295630709b@bootlin.com>
References: <20250528-fix_license_toolchain-v1-0-34295630709b@bootlin.com>
 <20250528-fix_license_toolchain-v1-4-34295630709b@bootlin.com>
Message-ID: <179806676680.962175.17325735423433956600@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIIPU2QQtjyaKZlfjFuWR59cyaC8lQ0e1rqnxWaI9DiPyPoX9QbRUXqJHdXb/T5vY9Nz7NJ4eH28W4Ka588KXQtA8P6ZC6WpDjKftL+kUHx0xORJL2ZB
 pse9LaSrn3KOKz7KI2vpgl+BCN9HZq4O8NjJtu/4vnQ38vzn/ZsV7lgHEv5ef8LXh7wg/Ev1nuVc2hUA9aBeNSSRh+M+Y9ZDT3bZsuD2t8JENhVPkD7gVNuf
 8myukUekQU+lXM7DxCirYzW41+Yi7QjuI96S28fAgqk=
Subject: Re: [Buildroot] [PATCH 4/5] toolchain-external-arm*: Add support
 for license file description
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

> +TOOLCHAIN_EXTERNAL_ARM_ARM_LICENSE_FILES = license.txt

Please rebase the hash files onto the current 15.2.rel1 toolchains,
retaining the current tarball hashes. I checked license.txt in all three
x86-64-hosted archives for ARM, AArch64 and big-endian AArch64. They all
match the proposed 9b47c67a1d24... digest. With 1/5 and the rebased
changes, toolchain-external-arm-arm-legal-info passed here.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
