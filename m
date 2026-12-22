Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8803B606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZqGFnUAK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VDBFKMCt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F42E60ACF;
	Tue, 22 Dec 2026 18:55:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lq-mq1CE1oqt; Tue, 22 Dec 2026 18:55:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9FC8E60B0E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965719;
	b=S+8kwO/uv6D5FdwalWYqrA9Yi3w0ZuEJOGOkD7eAGw7RRmbkTzJCaprU4IbajuvMh6v0
	 iUMXS126r7rgmq8ky7g/Xd/e3gur3ZsU3ypRbjraYlDYLKucJSxK2fG4r5yMJTQ9J9za2
	 20cE9o9Sae/zaTA/QJj8ILWrP0X+OkTOqGtATQLC0UwSxKRNfliZZKeG0x2+cnm78KszS
	 uB0wbgCyLgk20+cAkA4Atohvx0YoLSn6UnawRYO/bYMt9gcLFIArP10Is3MTTdcqqjwVP
	 DN01CGDvvwOdgbAKuRtmQ9ywytHiJx/OkOyrfq2DxDzLkrx+wAHomBAzCZfa6Ugzqng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965719;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=SsjV6Z0jdwwQyRh/E+LRbwdEI0Zxk8WVFANANgH3DsA=;
	b=oY8oNBS15zI+eVqqgjTO9LStDkQ5oTxtUqqFfz3fzpTGf7YpOQvdYXo6Z8uJwl1oqqTG
	 gS86Lf7e7iJSgepQcx/MEL+9c5sOAqdGOCFqHyhe++YJ7Wfd8YhW9uHhXMrL6+lLobERS
	 42d0qlDVMbH6wnz8IA7Z8F5Ab7rEtnzBSiRN1Xy+uba1KvGV19wRu9TI2wUn9a2wCY58B
	 qaF39AEEoNICzOXi9U11NrO2D34tvH3rySu9IiAPjoTNL8t+MmNc0vGQ09Kr2qLdjpgwD
	 HDzUV4uPPuYiKKy5EFIRJ6iyOVfMPNKFNt+5F74bg46+SZfuo5PPdSZZZ1cs57L29RQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VDBFKMCt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965719;
	bh=SsjV6Z0jdwwQyRh/E+LRbwdEI0Zxk8WVFANANgH3DsA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZqGFnUAK8c2psGxGDht5jVNfueB3cI0gjIIFBG3Yhemvs5HD6gy1glM0OoPr3055P
	 XSWmIGg36Q5oYWk1GmThOAwFqH45Rxo+HYXe39LPE+OV5QnyxGUdhVlv/ZfPPra64+
	 G8UMOd3tfGPmjso9x0b4YazsyzoESU7WvqOKyyTQNddZgVlsbnSO9skAVd1eyDek+6
	 L50fxAOzni6v/Cjr2Y+hZehjOvJZyabGNCBwkY2Os7j56vNn0BX8Cl9cvXBaZGvzYv
	 7Xsver/pHBcll9gdqWrPErhSU+Xv6DF5I/R975jUIWz5fu2XozLE+P6oeAvAfWVT/G
	 kmSg7MBBW7Kuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9FC8E60B0E;
	Tue, 22 Dec 2026 18:55:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 78007352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 69EFA60ACD
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qokJUvKq2oEX for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:55:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8F41660AA8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=VDBFKMCt
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8F41660AA8
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:55:16 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g511xQnn4W4Wdg512xeW1i; Tue, 22 Dec 2026 19:55:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965716; bh=/zDRFQL2+9V0eLz94hiCmD645a+Gelzd85bokcLwnbY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=VDBFKMCt/dAFq2sANx7uU7JKEYuBoO52sEdMKX85ls3z32rQXo/HiaqOLAbQ8rGvc
 ORcP43RoW/pw22OBt6xdxhKf5ejxA9vAvKI0wShFissKjtPoJ1THbwNXLjUQQX9XEs
 /SLZc+8/mcinBktryse/YPiiM5PkPcFa7KDZCLQ/mlm0hmQe3wV6/9MGxbxUaW4C4W
 005mUdAZPs0RK4KmrRCPVsRxIgTc/LNDyR7Q+ygguyvdqeLcKej/tGRMDWyO9lYfkQ
 W0T/dW3buF0dbBOxxLz28PrJZzcIjIMs/nJJRFp04rIEmccYbhdCfv2RGquj5tV1n1
 G8vmNFnesP0GQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: elmehdi.younes@smile.fr
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:55:15 +0100
Message-ID: <179796563184.3605261.14832528483993687022@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260316082455.1392636-5-elmehdi.younes@smile.fr>
References: <20260316082455.1392636-1-elmehdi.younes@smile.fr>
 <20260316082455.1392636-5-elmehdi.younes@smile.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHgpDA8Qvheiw2NcKu0esZUvAf2FDfqdOdCEhE3VSF9plXZxRaLg33nS9aF1enfvhXa9yJBj3QUZUOxBgSapQzCTth21C9cS3jPPpxQlCqdYB0pEmv4E
 wmLT3FGip73xMo1v3Sv26Yy5xoHq2H7AyxO2s4F6nfHadPXxWhY/R+uZmz7kdYCS+eI2XLvZXlRaMZCfkYs/x5wOf/rqJ4qpIJfHtW7pN7kpMkeJevcqkjfQ
 ssx/Q0AsQa61tVN80UteHSfVvsx6qhXtJRuKbiN373M=
Subject: Re: [Buildroot] [PATCH v3 5/6] linux: Add Rust support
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi El Mehdi,

> +	select BR2_PACKAGE_HOST_RUST_BINDGEN

I could not find a Kconfig definition for BR2_PACKAGE_HOST_RUST_BINDGEN
on master. The make dependency on host-rust-bindgen already pulls in the
tool. Please remove this select.

> +	RUST_LIB_SRC=$(HOST_DIR)/src/rust/library \

This path is populated by host-rust-bin in the series. Could you also
verify the source-built Rust provider and per-package directories?
Please ensure the library sources are installed into the host tree
visible to linux in both cases.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
