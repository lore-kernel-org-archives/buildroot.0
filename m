Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CF7606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JW8Qvdvr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QDuy4xBf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2231740C35;
	Thu, 24 Dec 2026 07:42:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UszmWNX2cPL4; Thu, 24 Dec 2026 07:42:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4092140D59
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098175;
	b=CsB9pXyiuuzI63HH2wWUDbKJwlFj2nMkOwWtunEtQU5AownArzX/KxQbiJXn9XC6gmki
	 H6dsuIPf1DBSF4fy/ubUJzw0iPDh7tvyK2Kjqnc+VuifzpdBP9Ez722RL/5FI6i+YaNfn
	 bBSM4POgTEf5CWcqaxNl3NmQ2Z82RWwnQB/2fYwfd9iQ386fGRenDsNlYmBIZTWF6xloS
	 tAndd3prH4sE7oKRmDJm2zuzZmCY0tJJzVxwxVUWnUpYZvgLEL1rJfgtlXT2nJgXtmmVS
	 O+Qhl1h1E88jnLM0m/H8On4g2310YLXeWSNlw1LNOb537Rpcb58c9s6Ulj/fjewFoPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098175;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=d0oCTcpmo2vvJ4OnivaMp6hYcZu7gjPvBDOGVDn00JA=;
	b=imec0iV/Pz/RU1JjdngWsWMbnH/6zJjmgKvU3H2cG/ZdwzSBYCNYlQMvVXiI4tQAW4CL
	 Ozz51IqmEf49VRnGJ2zTTsJlk5gpgsdyonRebl0sGNoO2E7pijcaEYbDYiM+9lAdmnODe
	 qgv4Jd8PUamyTCWBxayqJMKa0JPM0j5tXIqyt2mUpHojcbWIxYEayYsT+Ff823Cc3wFpA
	 JKiO1oBAg4Jh/I3TEZYwC9VK28hXGr8gBerOpStXQa0EEqtm48iqzt7q9GIeLjL1d8aMj
	 KMtzFzpfvkMYNQo15d8vOmJPsObHLr15fbMr6B+JzPHlzTOmRvg+wN5iruqV545oM8A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098175;
	bh=d0oCTcpmo2vvJ4OnivaMp6hYcZu7gjPvBDOGVDn00JA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JW8Qvdvra4EzYa8GQNU3HjR+P6dOD2FZiYGkKW56t0h5X5SDBpm0SJ3xRkZyV4+VN
	 g1NB3d3X7xAnCD9Xwghe2WvC8ca5pSp5U4dYU4l3q/Mo45BvOxQiAuPY97kaTBgRKe
	 Bpan/EBe2UngiP3os91IGxO9K0nbUX+YavfGcBaGoteeL4FPBwSuAhLjp+Un+t9FNe
	 5ESMXAjkQEJe7YzGFEkgz72dTmklS0hJqiKDN+nlwN9/wCESXehR51Hp4NLcr6F4l9
	 PjAN07/vV9W3+Yzv2xzust07pGhdF10kT2YOt5mwmjl2gd/CmSKICrN5h8jq0KGp56
	 ZzHD80H4aO7DQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4092140D59;
	Thu, 24 Dec 2026 07:42:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 40E3D6C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3183B60BC1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k5h74qGrvHHy for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0444460BA8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QDuy4xBf
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0444460BA8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:48 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdTJxJ2R3iOfWgdTKx6jj4; Thu, 24 Dec 2026 08:42:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098166; bh=5/nuxBa9Y9TKvtBrn6U6kt7L42QsNtp9id5VkhNMQMw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=QDuy4xBfB5mRlol8xZP50GQxRl2i6mDTeTXmgBLVUrwOIKBeeQlqgThxg+1QxbIyK
 FId1n7mIUioXHtF/ZH52fv4xYFtIp5BkWBfFYdRWUdz1/xzI6Fj4dzOGEhGETgbR9C
 L6JyiMNE8Ub+2Nk10pVPcqIJuCM9Q+SebltNfbK2FQqswehMLnrSlxABKR+RVqhaSy
 uKEnSNYT40JWZdKJXwCBO830bNvk9bhYBVbjjHAWLnqRUjK9uswV4tlLQfyQYmRu1F
 l1DxmppBeMZgFn5/XdMYtUa2p5nc217iXbZdf64o32mL7dlZCHwc5r/8gbWbbkC8qM
 fc5G8AYZCit6A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Mattias =?utf-8?q?Walstr=C3=B6m?= <lazzer@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20240809191831.1389128-3-lazzer@gmail.com>
References: <20240809191831.1389128-1-lazzer@gmail.com>
 <20240809191831.1389128-3-lazzer@gmail.com>
Message-ID: <179809816669.598798.13419447741527237577@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfA08zvEZP91InKRn5UOTsQ63lOXV0QwiXMQFF0aM8E33t/Lr18KQw4CyBvq8Ly0jgOW5wxwoDgN2CSwEUqeEfH89PVHMIX1vAAJ4ELG//cXLZzoOTOzk
 a/iPH2ETXNOCMJotE+YruO0mSX3oTop2sz7W+R8n7nK4ujJ8DYgklJEpzuNtFg2TJ49cH58UJmQZuhst+kW5PKSyBYtXQnRndCGZYeHJ6zShjUv1u1VaZSIB
 /NInRFGNf4NVWBGpF9Ns1Xcmowzuk92pG7vz4JmxTQQ=
Subject: Re: [Buildroot] [PATCH v2 2/2] package/uboot-tools: add new tool
 fdt_add_pubkey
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

Hi Mattias,

> +config BR2_PACKAGE_UBOOT_TOOLS_FDT_ADD_PUBKEY
> +	bool "fdt_add_key"
> +	help
> +	  Install the fdt_add_key tool on the target system

With this option enabled and FIT support off, my ARMv7 build reached
installation and failed because tools/fdt_add_pubkey did not exist.
U-Boot 2026.07 builds that program under CONFIG_TOOLS_LIBCRYPTO. Please
depend on BR2_PACKAGE_UBOOT_TOOLS_FIT_SIGNATURE_SUPPORT or enable the
required crypto support and dependencies explicitly. I enabled FIT and
FIT signature support and rebuilt uboot-tools from a clean package
directory. The ARM target then received the binary. The prompt and help
should also say fdt_add_pubkey.

> +define HOST_UBOOT_TOOLS_INSTALL_FDT_ADD_PUBKEY
> +	$(INSTALL) -m 0755 -D $(@D)/tools/fdt_add_pubkey $(HOST_DIR)/bin/fdt_add_pubkey

Master already installs the host tool with FIT signature support
enabled. I kept that implementation when rebasing. Please drop the
duplicate host changes.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
