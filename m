Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C5F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I8XJJ9hG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hplIjyBU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36EA560B08;
	Wed, 23 Dec 2026 21:26:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OgBDzn1H1NAR; Wed, 23 Dec 2026 21:26:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0B35360B3C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061171;
	b=QySsDRoCyK7+AnVHGM1kDovCcTz5LPXS8XLd2goBO5Cjyblxg/Xz6u8vDX2fj8nAx6bK
	 BFxObtGibRxI411iG4e2IHO98zLIAUB8xAm6XuYdkfU2die+m3ighvUOvMw4BG4Bl3KI/
	 phXBYKMwtZlGFlFilVJ3DatNLblfI0mTTw1LH1bqCxu7rWsfL+QFkYquf4WYdpqf72Z9a
	 E3xXCmAZNZ1jsNFSQmZ2FARfhMEZHdFzpccOpnPQZJhJZ3NXmjAHJaN6yOobGdzWQog/d
	 DIwskkn+lAlsxp0sbDEmttcPLXZQSPwxSaSIbZ7VWvD5LzmSFUQYI77tvAWyfw2/JYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061171;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=nWJ/WIraKBy1qN0qNRj2CVxoYhOsQfn5ClbeX3l1Lho=;
	b=U/zoHKQAogG56dUgc+oqluXbRVsdhW5iurlwuxxTluo5Vi1v5H1JnYybp8z+RDxwvFNA
	 MvPGQzwJJDjwwhS6C4aogjDDHHSNuPJfG/SKuxYMHnKqEXTIdJjjrPWJ0+v/dnYCawqFT
	 icSaz+p9CzJoi6o3TFjtQ7reDK4MI2gArxi2r06SMhflZWcvUHtV8ONp8x1sfHrxMyd9O
	 wsOZvWa8uecPRjHqOyZxbNThsaTMCPLw7Jf//rIcCnNw3OOQoTvvbcofDG36coFRqCUa8
	 uO2LA6Tsq1x2Nfo3PwPg31gytdjvdB+NdMDkpQcqw5Oe4q6HNBi6QyiXJVTNRMhM85A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hplIjyBU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061171;
	bh=nWJ/WIraKBy1qN0qNRj2CVxoYhOsQfn5ClbeX3l1Lho=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I8XJJ9hG15bf55tgLswK0fc2JyXDLA/u0Q8DOqvGSW0Ma4CYM78drWDqe7CsScrzV
	 kBroFiXbizkAleo0mob3r3UFzkfUEo/6sghL+gUKuQz7KUuN44SX9FDS7i7fZNWU9s
	 j2SjzW+NHIIX+rQGOwJksc9WVoU/m69hDHVOK07HpMxShyA0eg/5zf2mCRZHLcTjfw
	 X3KICPLvFZCZVsowKdi22IMFYEVqvc0tJbkXAaEqYPmlhIdfLd7Na5sJP6iaBJ+H9A
	 5yy9dg0bcRWxlRdX00n/9aQj3s3t/9rmKAafiM7S6QPk2vpNgkU/jKkj0Nn7IYVF4K
	 jiYXHvlud7Uxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0B35360B3C;
	Wed, 23 Dec 2026 21:26:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 04DB92F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EB08E608E0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GWf_DkpBouHu for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C21F9608B9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=hplIjyBU
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C21F9608B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:04 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTqTxSAPjFSE1gTqUxPhjE; Wed, 23 Dec 2026 22:26:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061162; bh=Ehz/ZJS1EMpum6EPuaaxLpQgB2VKR1dUxDAKP2RMgPc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=hplIjyBULmoPBpEg/MM7nP03CZDpKP56x+gI4klWwl3YALXnXZa9Pb2X1TrcZXEJI
 Wj6I204eqLZtzvV62rIQgMzzNdfx1ITUZX52VU4dLqH7Hh0Lsq8/fGwFptV6Y3hZ10
 jeCDgumaPUCYhHJafAmTtddyxsXP1ckM7fV6YKtFJUyJURqG3/hzbin8FSWR7w+0qK
 3ID6SRDBYGkdiDKWJadQnJO9tFlM/YnYTDVL6T4IvwR8Xd+W8A/zqJ9ITbSYKR6Uz3
 4bqEK2KnzuE7GYiNqoXHrY36ZO9LM2Klq7EA5kB0uIAIPQhtMYagCVzIzSsUDei0kV
 dTT9AXv0qttgg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261005223811.2094796-4-james.hilliard1@gmail.com>
References: <20261005223811.2094796-1-james.hilliard1@gmail.com>
 <20261005223811.2094796-4-james.hilliard1@gmail.com>
Message-ID: <179806116283.1039469.223545684859721265@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAWrhgHelCDD9RSofjzC2GJulZBcL8xY6U0lK8bWILsSsGfMQmhOQ/wjDQMgQ087GsTsC9YRiBAPfcC4buH/uAMyhwekapcX9WcrsMUDrD8P7avYnt6V
 fyyLsmMxntqq158sGUJbKS/qugvlcoxbKgf+3Y6fBVWlDAMLf/ZEGt7OoPQyoSw8dX9gxfHYOw68bl5bVGqeN5hmaTJY5Et87Y0HZhNglYDA4LUOo8456+aQ
 uk6vSH28qipqS7BFnpsDnvCzxhnCF8tgFEBAhDkjqNQ=
Subject: Re: [Buildroot] [PATCH 4/5] package/python-numpy: bump to version
 2.5.3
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

Hi James,

> +comment "python tools needs a glibc or musl toolchain w/ dynamic library, gcc >= 10"

Please rebase the Kismet hunk on master 2c25aaddc4. The Python tools
option now depends on BR2_USE_WCHAR for protobuf and the comment also
mentions wchar. Keep both when raising the GCC minimum to 10.

> +PYTHON_NUMPY_VERSION = 2.5.3

I merged the Kismet change locally and checked the NumPy 2.5.3 source
archive and all seven license hashes. I built host and target NumPy for
an x86-64 glibc configuration. In both the host and staging
installations, pkgconf reported 2.5.3 and resolved the include directory
containing numpy/arrayobject.h. I also imported NumPy with Python 3.15
on the host.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
