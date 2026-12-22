Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CF8606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K0zaFuNY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eN65/Fvl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E63F806FC;
	Tue, 22 Dec 2026 17:46:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DRFY9b34WQdJ; Tue, 22 Dec 2026 17:46:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 72CEB80DF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961593;
	b=VDirMxp/JdZaV1QELmLTbS6ZpezcMx5SMNGSIRBx+lsWfr8KH6I36ukEg1Wcw0LsgLHp
	 Y/kX7QFLLPJ4UF/F414Hl7mbORuMNgzckK79MH8sQbspOQxIM8QO6l21pHbciP2nKKWYK
	 7nEJzOsqhbNYa5cJ0HAuPJvGbOlNcJj2p4x9bWOD6wGQ3Xgljk9M0lzYrPunRuoB1YwRp
	 7aBSigJg6qS6bWxtTPDp43eJIHV9Ev+kIiEHTd6VzJIjm4FvJkdz2dOjumL5qZtab/hTC
	 hvttX+UZFuD1yWwg+CIhcemEqRSFTkvFmv5tJb/nyjI722Z05Ty2duV/CLTFjftPIug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961593;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=CFSre7tjvvgA7kcFeDGiiCVzLwCH2hs6p/K0v5hjjDg=;
	b=ILbfcs8rT87svolmJ5VbrEjSRy4jC/Z4UvIovZxFTfCAOt18sGbs5iuwOZhoLb9dY/vB
	 t4xX9m9lENsMe1ivkJbOicGOWi0+qmZRjBM+UumARlsphj8K5XTeGIMEfv5N2gVkcIFaO
	 VKw3deOAz3XuC7AF8w7CRJhAwXGjHVFGCF3Mt5RwR5xUrpN4Ap7JB7tED3RO3aTlt6xSw
	 z2k/fbxH3NKQXLwK2EhCfdV18p+4PbRkyLecjljC/YG0B092TCTYvh3iBOyYo9KsNuhGl
	 6/SgMXpDbpdx1ZQlD8eDtjZCqYkJoqD0nfZBm+4Q1+tatdv4XA7viJ+8MPOcsS1PTJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961593;
	bh=CFSre7tjvvgA7kcFeDGiiCVzLwCH2hs6p/K0v5hjjDg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K0zaFuNYvvRDMWwLmehc7NcfZx4s9gh9837y1/x0XLVIoV6SKkZijQffJTLS9zUwH
	 b/zt8Obk1yKZWfhJDS1myUnHA7kq8BEBDDYCilnRML+05/J8g6L8YKf8Em/jr1nRxh
	 Rglmj2MOx4cAurRAtN5m5W37d2DSAQoaxHnPexXggTiCEmNtRmg0+p0dJCvWlJaHcN
	 6FQRaHvut0iXcZuW2myYeaJix7MK18f27j5BKqGwh8+mFE1b469xIg397Voa1dNrBc
	 Y8nOeQ23ObQUW7KmnkRW+At6HS5eT9cBZlLIjihG1s9dyeYwqrg9H0g1EndGbc7+Fh
	 Q0W3EDodORKkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 72CEB80DF3;
	Tue, 22 Dec 2026 17:46:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 39F01105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2B61D60816
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MrQZ7K3CdHQA for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:46:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1BAB9608D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=eN65/Fvl
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1BAB9608D2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:29 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3wTxQIzgW4Wdg3wTxeFow; Tue, 22 Dec 2026 18:46:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961589; bh=S+3KLdtKlU1uhkZtkDfqTLO9cK96nENyRfSpo5Nbkb8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=eN65/FvlnHIDuy/Awd1THPSTeXxYSwwYVjVe8nSEC4YIQ4p4ZzKQdVa1jwbBrx9tr
 5r4Di9cG9eIVr3AOZO9NtRgA1SEqJOg4f6E2dqFxhSeyrfwle9HKhOgiSRv/Ou+KVT
 zOSdGp51DhUc0DJ2DWxd3T/zRS+8Be0kT0XNnJsr4W2hHWqLDldRitiFCsKeY/KnOM
 A1luzX5tGCdzewDbDqp5+t3Qn/nIy2p2r+Wm1X08gMCoFyphdn97Y/Mfodx6sCZcsi
 TgGdHKpXlBz1MjzFES/JYxGa//QfMjHctrk5WtI8VrU5hBLXJSf49n+Xnhq8YzmtWG
 WMX/Oclig23aw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:46:29 +0100
Message-ID: <179796149691.934420.8269724446710448632@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105132258.1868556-2-yegorslists@googlemail.com>
References: <20261105132258.1868556-1-yegorslists@googlemail.com>
 <20261105132258.1868556-2-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN6EN99zZfcndqN+iVmYQYwB7GF4ugUyBAwu4QzrWSqqNFG9Hw2Iw2kEoNQ4iK0YvM38R63ZrYtQ/GzMv3uHT2V6fB0yIJi4VnRPsTYQ5jcs/TineMFs
 Y2ZW9JhEBSItnGgJVpWWkSlpZM7RgKGFtWj0og7midOWD3GAgcTr8or6nxnwNHIZR2NaU0IHj1Ri0SPJVIAdLE+ntNhvPB3iAq5KU3WoYjf5mAhJJ3ePYUdU
 XSRUXblFUkoRIR9mmuXQQilL3aIdaGc5w9FqHVhCAOIl40ITq3ktEne9iZ78y8gmoQn62D232nj7LKcwnPXHHQ==
Subject: Re: [Buildroot] [PATCH 1/5] package/multicat: download from
 download.videolan.org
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +MULTICAT_SITE = https://download.videolan.org/pub/videolan/multicat/$(MULTICAT_VERSION)

I downloaded multicat-2.3.tar.bz2 directly from the proposed
download.videolan.org URL. Both MD5 and SHA-256 match multicat.hash. The
new site avoids the mirror selection step while keeping the same
archive.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
