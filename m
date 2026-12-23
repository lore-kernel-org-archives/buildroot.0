Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9224606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c2g42Ppk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jkgMbrdr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 888E660A9A;
	Wed, 23 Dec 2026 08:56:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QyKpckOocaDm; Wed, 23 Dec 2026 08:56:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B21696070D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016205;
	b=Ij8X3oi9PJIg29WW6D2ZZ4gouj/v4oj6VmEpypjT98AOx9dnQqofHCyuBtjV04Ygn1Wj
	 cx3QQAHGHVmAkO3fo5FgNujVP5RSozBDx4CT3KV3J5C2ZXY28Am9TbKEjBvMjKgfdItp5
	 g3TwvJA3DF3GPI0Gptzn39x44Mj76D0xIdzrarAMY4VJw5nV5fkXYI2unfV4Q2lv+d3Mi
	 YkNP4lZYrd3rjGHJ8uGc4tbzti2GKQmf+H7sjduMC+33MkHnF8wrnC+UJeiiYLsYIfOs3
	 GKqxjZiuH7T1mGc0zjLLBRhEenEPnZlaK4nsPSJP/02DQHs7JtN8uHGmYTFmkqdwrnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016205;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=K1qCS14T22Cl10VTg8shWYC2Fi32z88kdXiiiQQ0F/k=;
	b=iZSvcMuUvp3dLXG1SbZCFCuH4kIoeQYRSKjWVfuheRBlrzMu+buS9uSQLeRHm7kgBd+L
	 s7ePjJR++rBtE8Fg/hXbli9W1W32gOsjtmy3WGF1NuQL+qYSsQLXt3RJYmOFEx6dveYon
	 ijId2BFCJfSAQB2vjr5pU7kRgJqQbg8wp8N0uYzN6Hyj4sYD2SXKQsgBQKardmUQIQuQ4
	 /ngG8VkZgFhej4GW83O9ig4YJnIMNmD9jaK2JyD8ZqMVp2SMk/FDsAHJqUh5J5CLzBeZe
	 6amiYGfT4ndXdTwEo7XTXtELhIapDwXZKht8MmcpnvdrNduQv45YNcMuNEsgnwrEg1A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jkgMbrdr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016205;
	bh=K1qCS14T22Cl10VTg8shWYC2Fi32z88kdXiiiQQ0F/k=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c2g42Ppk5WfrUA4bqzeYjNy7sI7WrURamV9DScSYgsCg2KIvdTS1V6O9kQrj96gOq
	 el2kxI/zRD3zGFofg3kxmiHa15sYROi5or/x66Y9Fb+/hCo9zU3xQ6D0xMotwkafdk
	 4gVjlFF597WM73UDbjhobQmZemsxkDVdl3PoJkDgpWZTmhxKArk9OdK0weXfj/ZDfB
	 uUmttaheSnXa34oIu2dWNzMXDkAxLBTTYoFCulyiudTPSYBjYvNcbBvrRSKqsLrmQn
	 ty2iVIQ3ThDT1JZH9Lq9C3NB1oXHfoqnjxN5AjkfY9SYDDcstQUsg2ACUo9Y9DT8x+
	 bDJDENPSAhWgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B21696070D;
	Wed, 23 Dec 2026 08:56:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5CB8922B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 42A38608D2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eD6SrSSIDd2p for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:56:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 666C06070D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jkgMbrdr
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 666C06070D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:41 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI9Ix4Xbe6VShgI9Ixh8sO; Wed, 23 Dec 2026 09:56:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016201; bh=WVzsfoM80xti/DlpRndFj6yiOCVCahfwS7KZPXV7t6M=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jkgMbrdr2vmm1ut2W7w+muvZBjHVyINGoi92F0iiNbWSuNL8nFnSG7QPm74TEczsS
 CQJFbxQhsv0LwolvIvRnVRXFThOoL7ezEpuF/RcyBCkhMYf8EjBZut6Zxcs3YI6cae
 fjR2nVOF9XNzgCTP6aiac9j4UiVpKuyhrxHgmOAk3P0kfGC0tyt/BP4Rm9R07H4Ow4
 VbFqs7SF04tuRFmBxAKhNqBQHi0PDCAFlAlA4H37HHAg75eDWyKRV4Trrq8ALqyLAT
 SCkZWv8xUtxcY3O6jA7SZcR5GaQkNi0FwJsvZ/krtNUO5bEUMz0hK4KnTKCvEqvoCt
 wBz2fSPfn7+HQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: j@j-ernberg.se
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:56:40 +0100
Message-ID: <179801602329.3730859.10010728612216134718@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260614155328.304282-4-j@j-ernberg.se>
References: <20260614155328.304282-1-j@j-ernberg.se>
 <20260614155328.304282-4-j@j-ernberg.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFA6CceO56A1Dq+Xskb0yoTCm8NQLLxJ5UllrWBJwuk4t6J8xuD2GQW9Uhhm6Xnig9qmrT0HeDt+LSBzC5Um/xs+4yHO6+5RipArj5zorxOms4d/OeML
 V0Xg813vB+76QqtkwdP7/nI7NwHP5yEPEsToVQ5az8BXf9Yatgj/pz24YqDdTWqQyKgN7xdqwhkYzS4qb7uIiICIZAKIJpU2zoZODIHFcuvgfMehUBKlRrVd
 gOppyKJ6naFWYF6hV/VoLg==
Subject: Re: [Buildroot] [PATCH v2 3/8] package/rtl8188eu: Conflict with the
 linux-firmware rt81xx sub-package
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

Hi John,

> +	depends on !BR2_PACKAGE_LINUX_FIRMWARE_RTL_81XX # conflicting firmware

I confirmed that both recipes install rtlwifi/rtl8188eufw.bin. With a
kernel and the RTL_81XX firmware selected on x86-64, olddefconfig kept
both packages on master. With this patch the separate driver is no
longer selectable.

> +	depends on !BR_s390x
> +	depends on BR2_PACKAGE_LINUX_FIRMWARE_RTL_81XX

There is a typo here. Please use !BR2_s390x, and consider adding depends
on BR2_LINUX_KERNEL so the firmware conflict comment only appears when
the driver would otherwise be available.

> +	$(call KCONFIG_DISABLE_OPT,CONFIG_RTL8XXXU)

Could you explain this separately? Disabling the in-tree driver can also
affect other USB adapters. Is this needed to resolve the firmware file
collision? I have not tested the hardware.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
