Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D09D606A336
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W39+v1kg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PUy0z8KA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 797746069B;
	Sat, 26 Dec 2026 20:06:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gnWWVkudkV2T; Sat, 26 Dec 2026 20:06:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9A46060649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315593;
	b=HBuK4jmWrS3qOLENPDw6/dpoPu0G/12AD5Jh6hpQg3h7HaLFa72L9QtYmCL53OI7F+AM
	 noNso5u8MwwmvVj/tTmDt0r97C1hCfDDzgjP0MQzxaiJo8TC31C9w/TPeWFGK0iOhDiOs
	 USG7r16AtQYvIeCzxb6CM1/blbDCeiMeN7sOEQIYz0WuxLcHjyiwfZ/3ON2MXdTN/kBES
	 v6DSzGIzXU2N/ZsfY8Gxn2Yy6bcEmnQxnPwFI1bmqQOXgZUE66NNj+uUtmYu4ukttClcQ
	 anUOOjdUqQqyvqJb6AcYvOXS1pFjHVRCpso2Tonu9oQ4ku+Qnl1RlFvLcAbJMkFOKYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315593;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zmx8DBaH7MlCDtZBsdQDzfNQ3qTB4jAJjhyNr8Rrc7g=;
	b=l26ELtjqnIvsKzhnxLV01Djyq3RX8akoO+cAVKRkwHDlGNtBbr5Fq2fiDX7XC/+VK6b7
	 hF31HHaVVjFhmIbfG9sM90oQQErDnnMLiK1DhHhgFnJhIS9clLdjFxD5GbpflnqgWX5BT
	 08J0xCnWJQ7Eb8zL4zY5daWeHmu2dWvZzvQscKRt9sMQ+Khu4zyNl+AFnlpVkRyA+8JT1
	 4kGA4LyKQqy7pwt7Vcy2W+eshwCI5XK1fNilorJdP1aC98dmXgKwhyt5Yj44CKTWklCmM
	 sglfCluENjg3GP5v6dJVCQiyqe/3aLXikwY52tmS/bt4VYs0xkYqj3lb686r2ER4nSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315593;
	bh=zmx8DBaH7MlCDtZBsdQDzfNQ3qTB4jAJjhyNr8Rrc7g=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W39+v1kgemEBVNLMkZ2wBSBfWMhzLGI310zkb60AsZFDwexOm7qvApoO8OiwbCLSe
	 PneGAl307u8PPObi8owfLRgJY8D/RvA2gftpnUVeMSBwjnWmlKWcAAG375tjQSaZmh
	 GxAlBqpYmbhMMfesVRF2ujfTqQTWYdODMBR99NBZCbGw2t5mXERE5RO8/Hl7KuBLq4
	 +ew0wtPQhu+lg37PsortgqXSXcMqWuNSiBuMgmvi/bSHzRhTgSK6OFtIi8KO4s7/Fg
	 czPsKxuB4QlR4Ey4mr3n1RGs0tFquEOxaWOOrK52DvWaNMhiA/knDuvIEKuO6TTvd3
	 WEO0Vn3RohMoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9A46060649;
	Sat, 26 Dec 2026 20:06:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 74FBF49D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7293B40087
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i5VlXPQ88t6S for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:06:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3F50440082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=PUy0z8KA
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3F50440082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:24 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY1zx9uwJct6mhY22xJEpX; Sat, 26 Dec 2026 21:06:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315582; bh=QL9RrRRXj53VNRq8YoJMu2UZS0mhmrAH/QXLip1v4S0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=PUy0z8KALjiU9XjYm9usxUfp8QRABMQutp4rUYiS8J9WDo2NJaE+iRMhukbs4hVv4
 Y71xPmlub63xWbokFTfjdc0E/qlGHqM8njZd3dze9KMrd8Npxd6Dl5jBWPJ13zJ7J5
 mIiHlERZ5fk4TFHZZuRH/0EpNkqCcNFJrxLsLwcVM/IVnP9yniT+IUBh5gXnUZSELJ
 exedx4KQUTSH9Upkp/MEft5ZydkuIwgn9aj3d2Z3JH9tVO0Ld5uewQWEorX1SKlohL
 0MPpGTiLxV5hRkdHfNpMra3uRFHtMMmYKU5OzE514juSTRp39QBtfNghbxyrYxtvJr
 +2KksY6xTS8WA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, svromanov@salutedevices.com
In-Reply-To: <20261121180219.3583305-1-angelo.compagnucci@gmail.com>
References: <20231117094429.30820-1-svromanov@salutedevices.com>
 <20261121180219.3583305-1-angelo.compagnucci@gmail.com>
Message-ID: <179831558215.1338684.10672314176092593718@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:06:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKaa8/JZmrKV8s24U3WcezmOtxCtJ1BPxwZxXiIQHASpbWxUH1xIIBAbVLvE8ojeaCHDCrHpNLB3OO8smpOEi/K1Ssdte96NYq/C/aCVhMhIrPQgdryq
 s36PYND1V1VwGDbBho6RmU5BX8NzA3D0w8ePsz9pumewWRZimcwXf7nSLxsiyrVPtQ9hmo7L75488i+c1OOtSE/AaRlj+j4IIug+ufevKF15wNpo/lVW68uY
 Yz0daVyG0qIIkVJdVHn1QKsvvbQ/D8d3FGgyyXvJLDXq8HLMBfebs6RtrusVH2OA5Poy9xUND0pTe09hom8ttMu5QrQiRVHyqrgk/+kNVik=
Subject: Re: [Buildroot] [PATCH v3 1/2] package/ck: new package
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

Hi Angelo and Sergey,

> +CK_LICENSE = Apache-2.0

LICENSE starts with BSD-2-Clause and mentions Apache-2.0 specifically
for src/ck_hp.c. The installed ck_queue.h also carries a Berkeley
three-clause notice. I tested these lines with ck-legal-info and both
files were collected.

    CK_LICENSE = BSD-2-Clause, Apache-2.0 (ck_hp.c), BSD-3-Clause (ck_queue.h)
    CK_LICENSE_FILES = LICENSE include/ck_queue.h

In ck.hash I added

    sha256  3f11325dd9e6ffb8ab4d799536a422047aa5920070e4d948da3b9f598ae037ef  include/ck_queue.h

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
