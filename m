Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E783606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IxhW/syr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mIED6fpN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF4AE60657;
	Sat, 26 Dec 2026 15:44:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bc-R-EuzY_iV; Sat, 26 Dec 2026 15:44:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1F22F60623
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299894;
	b=ksDPSi24jxhQ8B31POd82dI6UCgHey6oSm+1/A7RMirYN8g7aP7FHtFcz57hQu1ej8+J
	 06EwXtFJ5oABlKQnO3NV1H0YsCSB6s4BRUElTd7+fMKpEo5064sS99N3WykZcojzR4Biu
	 yUVZ6SFfouUAbPxKuLtvOYCcNJ9ccJZjPRSprXadjer1j5jEvW/KhCoBD9UXqaUQSLcxe
	 3i9wk2fh+hN8fTYtD1+gAATQ6q3kZVrJ7062cJgF1CrwU3Ae4P54yVyRaGW+YugqSfKE0
	 hqYnjw9jORe6kAgF/Ky8uycRPK26h44bNUNvHPQ1XGxX/6PYgRh5gr2m6U9cH9bb9HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299894;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=KAQEJJ7yNB0JG9yGDxunOrKzwhwZu7mc5NCccfPBeNw=;
	b=PTxqkuexaUOcQy0aAXbyxh46XxjWhjEwOfbERqXMHXPGCRfl5g92wKX4wVoOJPrL0B8A
	 Dc4PSsn15SU2XG0Npxy2qvLEmmYqJTcnOcJxcXY/em359ZROfOgw0VPwq98ful8CndG6H
	 JMLzDDmNyUj4cwJPEpM5gkPe5Ajggz0Bc9AvhK2bGL4svlN1ggtGr6UsKDOPyPQifBE+0
	 tDxGEe8Myt6clUasVqa5uj6uPS2u/sr1Cf5EtXp/cOvTaf3+hy08S3gPi4bxA8Jb1trs8
	 oXJybjweZe2L3I4aby0XV41s2GgjoMjCIIh7a8qGOB2Dw41C5Ia2UPZRn3q7rKwiL1g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mIED6fpN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299894;
	bh=KAQEJJ7yNB0JG9yGDxunOrKzwhwZu7mc5NCccfPBeNw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IxhW/syrrTJk26HfpdnQqyqtRgWk9i1EuA5xZ8qcofSFMwN6s2CXniqk8g7qSs3yp
	 MBynY5EK1vELrIFrMHkBHeyEH3tnKoDEnY3l0ardlKBVD5qqo3gd00Q7PXhg0BBkZk
	 ND8g2PtSrBMFsqMjFvZYmA0meJziQGR97EbralJVMG8xIVr7NmifjIEONj7rS6xAOg
	 +TwlzbQZSig9OeDnMepN3h82J0proJXbj8MSxtk96KAfPMQNvgphV6rv5hEZg9awXG
	 Onp9fWAjLWkCaclUvZdVfv5xo39vIWOMZFcBxZ+2GuYnvD/qca5kxggnj0CYFFAtCG
	 6viA6jGU1tQ0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F22F60623;
	Sat, 26 Dec 2026 15:44:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 20C3B22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 06A01605FD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DWbvGO9zR2bV for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D9D0560632
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=mIED6fpN
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D9D0560632
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:47 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTwox8Cb7ct6mhTwsxIZll; Sat, 26 Dec 2026 16:44:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299886; bh=AOOU6V/QTo0fzpxNn4Q8zHm9AWgPmrc8p+WTGjXbjeQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=mIED6fpNydrqouXkTc6cGAQvVWNSuFSh98qTXZpU+xJGib7rMkBIxVClbKNr1Qnnt
 wOTijiP/fmhXdmjOXCB1pjVSPHvq2afO+J0U+eEJpsrNOhifAZ3wSByvK0mbDrN84T
 QMj4xHBZlLA483PdroqbmoiSkuQt1QPTJ6VAjrNE9lfaGfxMAvaA7bJjFrEJnAy9nH
 jghC0M0sOTCOVD6cLmEOSP6f7wnsq7q9DLmOfGjjG6Uastddk+pCtPdWOsof3upa0H
 Fem5IHbbMFnDo0MGbzAGHlfYHfWM+VpYnN1f359I5MRoXf8G5pTuigtu7zwpX6ZR2a
 oE0Rr4Ox1OyQg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, christian@aperture.us
In-Reply-To: <20261113114731.394941-1-yegorslists@googlemail.com>
References: <20261113114731.394941-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:44:46 +0100
Message-ID: <179829988604.3125045.14842275001980975196@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEvAvX9DtVKT6sPIwMoxTW3FxXT7eO2NvwGHHJUY5fcXtbo3ywYyzIdA6cIhG0m0DjLSxjVKuqvRVzi4jS2yohOl/lo8w4FkNpzW1oClb0bXFjighoW/
 DBCsOFq1UuwM3TcgJb8n3lWycw6I3eA19P+CuoFRQU6/9ZOQ2apFNebtNQt4wCihU5XL5TUd6fJtzsOrRxobypIFzOzrp28+CTjDF3/tZ45JUnXfRZVV12nM
 wgo3+9mJZQxfOxhySpDebztzKE8ga6JVrpff4RW0DUux4DZs59aqi1Zqe+MQND+WtLy1wB4qw+ooFsP+7IiLzg==
Subject: Re: [Buildroot] [PATCH] package/go: cgo linking needs NPTL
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

Hi Yegor,

> +	# cgo supports uses threads, and needs pthread_getattr_np(),

With ARM uClibc and LinuxThreads, the target cgo flag disappeared as
expected. I would fix the typo while applying this.

  # cgo uses threads and needs pthread_getattr_np(),
  # which is not available with uClibc linuxthreads

This overlaps #3079. One fix should cover both submissions.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
