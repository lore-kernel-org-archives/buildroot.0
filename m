Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2239F606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pEmEg3id;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=e2PTSWLN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EFBCB40B09;
	Wed, 23 Dec 2026 08:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vFXLmaMCTCn0; Wed, 23 Dec 2026 08:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3119C40AFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016086;
	b=jRg1ADACRpXUIbAZLoHuO/4OkY/3mU2smtQhZvMpPweUh8lTvjKKjcROxaBuLGcZ8RGJ
	 ObbWp0izUwq5ydwF4XhDbnp9N0FLEvb0bcG60Y4gyoGSRIrDYirR+1YjZhZ+aal38gaVg
	 Eeup3fbCy5ss38cQeijetuHwgaF+vz+WJOnA2dZjl/RLKvhAeUreHje25q80RrtC7/4Ft
	 9RA690h80aOWybWCW527ItrgJax5J8DaPshmrziLf9QpaImb3ZWESWTxhjEfLh2FlW1+o
	 4u6Ku9Q2ebeMs9lyFWB9Cb/tj41C05qPYQFvMubciupo3U+vjHi+hbEjXF6oclEPA+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016086;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9fz1X3wyvuPW8DWENEibvS2cJDvQTnkW71oVCG+7oSs=;
	b=BfzGCihSit/Xd9TrOAXiyRGabMu0l1AbbcQxNaayYMo2CjWSw9YXxo4Ih9e1vpuoV4a+
	 bplyFY1ML9hk1V7iqvUKcfEOSsYxuTffU7ib+QWuRgErd0pIi38fe+PpgU04AkXKZNxMO
	 87wMkTd2j1CLduuaOG90vLlgtGIJYuFq0dZcvwhDqLj+k6qtsdmHIKAzl8HzYvhXoeuiM
	 wQ7w+HQrIvBHqO9DgC/fPZXQ9wU6PbPSM4shHZuDG2uPLV7BlKTeyJ1kueutZpy/PXkBX
	 e7fmmrziycNXmVSmzQmbxwNfvXTnS/qpmJbmStfpQcRv31m18cgl7ERmIeXxsXHYLWA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016086;
	bh=9fz1X3wyvuPW8DWENEibvS2cJDvQTnkW71oVCG+7oSs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pEmEg3idaGOlHwDexTMal5mIRim0AXJCwiHfcA7ZXhE4b+F4PVZIsNzUn6BaD8JAC
	 FbkznR7wI152sOG+gYb/BP4VwdN2SjZrnedSff45Up6Vs2M+4By/eETp8gzvRg76nq
	 0bYgQhMLouWL/SiCnSTgfc5fQDBtdZ1EgNCGmiFF+pShIvcH4TF5sg1Zj7E4xECKTp
	 MTNR9dtOG4ZbUpK5bf7hR/IM7fDbh9jFT9x9Nz1hxinXjvJ2zFeC3aLShZEKQzBO2P
	 dUNAT/KPumn1xi+MmEQIQIXCexTp6ATVTqF/XG5WUZxU8HTQVbkE1Db9v7nwuVBFBI
	 N/QavFJCfpSDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3119C40AFD;
	Wed, 23 Dec 2026 08:54:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 56EE12F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 48CDA60A99
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UYYGpumPMZSc for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6597F608D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=e2PTSWLN
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6597F608D2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:54:43 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI7NxQwPTV5J9gI7NxCi1u; Wed, 23 Dec 2026 09:54:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016081; bh=3EEtR1c6mG6WoLSckz8UEJWcSWJ+BX/9XEgPcpGbc1w=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=e2PTSWLNISqLNgRKi9Kd2EQtScbi2IZkJYjMVKy00ASqZYiirFKDQsHPIySYebCoy
 KhdfglN6juiuNvX1wa8KgkxyPFujeiMBM+xBQJJVky8OMIo2ATMCR7xCbOyrO62MIG
 x1O1bzTpv3e5ZhjfGdOE/5lMXJIEQKcG6hFd2F0WZ1lSzJHtK8TLP+t0P8K5737Qoz
 xrkj07TBVDUFYDIXQT6Z4LIo8JkVXg4QKgK0ozDRdywyi4+y4gHwvyfy/8Iq4RC2qv
 mUYItkkMPQGJMyDKufEHUqxOtGh51/ckzWDtIZSQ3kvLXlSsphWBsZvNBNU0eJW6pv
 Iaz1au5ZdnS9A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: frcomdev@gmail.com
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:54:41 +0100
Message-ID: <179801602153.3730859.17627959237875575601@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260504151620.1877-1-frcomdev@gmail.com>
References: <20260504151620.1877-1-frcomdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJbQZ1qkOIjpwssNUWRwiuSP6sTST3yQ6s9qiOn+8oQ6tGkZcBYbndxzK9NzwFwMf/PH4YQEq0x/lg/8v6NRH8zVwsV7eFaz39xt8dI6WI+ImvtDnFvW
 ehfmUQixceAdmWX+ivCy7ilrcB8JguZmvYsYaFmEx/nTb707eWpczG30FABPPw3jmuZhSh0PpJkd95J3cR4a9KDqvCp1am7w4L/zHqtSagRjBdE7MLXoj41n
 8Owm0r88sNoadzSpdtHlHg==
Subject: Re: [Buildroot] [PATCH 1/2] package/python-fonttools: add
 host-python package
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

Hi Alexandre,

> +config BR2_PACKAGE_HOST_PYTHON_FONTTOOLS
> +	bool "host python-fonttools"
> +	help

The fpdf2 build can pull in host-python-fonttools directly through its
make dependency. Is there a separate use case for installing the tools
from the host utilities menu? Otherwise please omit this option and the
corresponding Config.in.host inclusion.

> +HOST_PYTHON_FONTTOOLS_DEPENDENCIES = host-python-cython
> +HOST_PYTHON_FONTTOOLS_ENV = FONTTOOLS_WITH_CYTHON=1

The mirrored Cython settings make sense. Please include this change
ahead of the new fpdf2 package in the next revision.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
