Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD636606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=tCeKEYH6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WXH0wKgc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A976240BBE;
	Wed, 23 Dec 2026 21:26:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Se0vmM0a7nhd; Wed, 23 Dec 2026 21:26:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C6AFC40BAA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061189;
	b=a+w3Z5MTrNQfaxK/polNefFskdFEPX8+I4wU0zSA+NSsvigYIMIjlFr8XIe9+qNXAuc4
	 vHnsnbO6EHtFHZdXn0EKc650HjRJk3sVyj0BQRXxX2GE43rSDfICdvbgz5WXH/BNO65JB
	 HKctiRwB+GdbQ93sQHI8kOc1xjw5cVmmwg2evNk/tKeOvnS+CE0wqEiEr3KLtFy+Qri0n
	 gWvy64sk3IpqxdRz9I57ZjKjYlCPJ0W8iaVi1gMc1McNXlbCVTN1Bq3f+mNsglFjPwGt8
	 oyFBJQD2gEyWmQ/QxdHUGzjRHCGXD5flxxMs/Sx6bhoDdOtkr89XIA+j4OTbSUlviCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061189;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8ITBinVK+QJl4QBlrv0T5MXRBhrcRpvSNurq8rnXK84=;
	b=nkC/OXuTKhXPw7I/PKNJXD46fznEzaBryGfTw5DtEhzIURFWDq0pLZ9LSzEHA4NPnc9h
	 uM7c0VDwankthfjs4FZ2IuVVd2zP9A2EnHQADfMsqJndj8tEM8JmaHIK+NgU2BXqqqUUz
	 sg8IhLkCkAkI6VcDkbOtU6uAid9BBCF7vYWoduKEkVb9vUGYYZ5I1o7xEzU/rWZeu7WRo
	 STwfadaOtdZC0mlsmwkITDtVWANH2uK7r98b7SMbWhJ8fBkbSgXqnovMz/gwYF3M/wWpV
	 d9kw/5yJIbOAp/vFqMitgXOTMYWOGRQOTym1mb59716kYbjj4FCAuz38NKeIA64DboQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061189;
	bh=8ITBinVK+QJl4QBlrv0T5MXRBhrcRpvSNurq8rnXK84=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tCeKEYH6NOC6L1iv9McIvBD5n/NE8xK82iHDxNYYq0wDojtpQ6hCtIAvaEdIBNoR+
	 05cmiU7Q2JzVrZGUr3Gqr/1O4KCSavFl6ZZ4ByLgnzgfrEwEWgK6lMzWCCDKyyS5uW
	 HLqavzc7GufyDyOqMFl2TCRV8QtDD1UYfeahycK9ia9Aw2P8bETASNIEW/9fyB0JKa
	 KJVjfBps3f29ygnIxbtYwC98EPK2+9MZ5esd5xPMOdrPfSFnmhXkCOilhdl+lYVqZj
	 X1QlLA3UAexg1VccDt7skR984l2WvfPbvrliDrt15TfpbzIY+BqiYDiLUb2ali9SL1
	 sF+LeW7kbLmOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C6AFC40BAA;
	Wed, 23 Dec 2026 21:26:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AE8673F9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9257181025
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5h_hATGke_1F for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:26:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B203880F76
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WXH0wKgc
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B203880F76
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:26:23 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTqoxSAbTFSE1gTqpxPhp8; Wed, 23 Dec 2026 22:26:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061183; bh=cwLjXTvCgXyX3dDlM0t5lfnYfrzj2Sm+oqH7hwPF7h0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=WXH0wKgcN5iN0FBrIGOks/4uWawxNT76piyx+32oh2MvF5cBDvqCLIPjkIXCdcn5p
 dNhqoptLgjilbK3IzMRs2yJZkI6vInbe4xSoNQVugyA9X3kznHoLSWVPRkbWS/748T
 UPtNeUoGFOYOveX50GB9wK5n3v4D34pon8+Riu14DdjPniDrOkFIexzLZpDlJrTp4R
 ZnjugmwQxe5ThvBacLs3Gn92tXcpLzEDYNgOHIoMHfFoArxHfRw4ef7NI/0WOpsTUP
 iuvOXReDnUlXLxYHxVZJ+68n8fvU8UcM9SQq5HVeBL+u2wo8JHGTrTkDtLOj2G5M5x
 Jcm6Py0MVkf/w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: TIAN Yuanhao <tianyuanhao3@163.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261008111307.4307-1-tianyuanhao3@163.com>
References: <20261008111307.4307-1-tianyuanhao3@163.com>
Message-ID: <179806118337.1039469.17180848053195074822@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:26:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKSfWab0Q7ECNUxA7DxtBRWsq1zcrzsTs+LqnQH1W4r2BJdGzM168QrZSCHtG9lP0yWa5M0MOFE88tsqcqv11J1lwX7gSLsto6Zjxwyctjbg30kJItCp
 iXTYkAq/FKqG6CnHMm8XLU0iVcCCGc3xonpcVF8NSt3MN2pl/ZY2vQeWAa7NNQGczgMDsA3a9kr7B5xB0z7GaOq/fZ6zRUaELlXxktzp1FaPcB4Ptn0gFUse
 nPPMx/2M0bMY3yA50QKCz7XE4JoIOUm3dftym7Map2k=
Subject: Re: [Buildroot] [PATCH 1/1] package/fakeroot: add patch to fix
 build hang in Docker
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yuanhao,

> ++      if (cr_ret != 0) {

Checking the return value also avoids acting on a stale errno after a
successful call. I built host-fakeroot in the reference CI container and
ran fakeroot with id -u. It returned 0 without hanging. I did not
reproduce the original close_range failure in this environment.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
