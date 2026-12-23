Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7279A606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=btvgDeUE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dpp9hEu3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4FC2740C59;
	Wed, 23 Dec 2026 22:58:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x_9ZTPl-0lGY; Wed, 23 Dec 2026 22:58:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 67CB440C29
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066732;
	b=VD/w5R0bLQCP6yHijinbPhO6m5KuaHEwIbAo6mQ9lhlrUp2EW2jpqEqZD5hGkiNjygNh
	 MBfKaIZdlxAVzDQKnULjur04Ao7G8PR9Sf7bE5ZZI33Yh3txCDhj9sI7UYm4dIAA7WaBF
	 Fd0s0G1gL0WT+wNGsRH6ITKJx4ScLYxl+q98L6B5zG58DSau0pix4vmrxDyyjCC6JVysc
	 jPOwJvW6I3tSsY70bHGcUnBZCnldSFWXWjSCui5NlfksnPb6cbZ0q4zV1anfwK8z4Ggsi
	 lKLOlA7WQRp0AunxdF269tpsJeU96SEIHgRzPxvfZCQYz4ngmPvzLPFiZgzKp0fTwLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066732;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XaiNbRhTc3qpd9hs4gf5BvMFnyhVrLfLN/LwC1Wdx+k=;
	b=ejJlXYxC3qlOXxV1Q6SLIXzdg/JG92l363b5mlOovfMtIDorLhAgiWbyU7gJt8IEr8KX
	 U6owKA9qX90n5RPNi/ksa+283xg1IG2vT1In2njZPCuUZgyeGUllF2QrEK9FLoGAQchU3
	 ykqQnZGGL4Mh5Q0062sl5sNAloLc28jEkUk9g5DSlhlWf2hwI/oxbNM/pACkrYhuN30DZ
	 rKgHM8Xvhkz9NIu9AlqaIZpuJJL5KBRexRv0Cqy3k7BsrOo+MjtKFLMSDuYuPrZ/6Rm8a
	 HuHItMOn5Ytl1yW00FGXgO+IEFSmtifPJDymu+6BWRV7DyVi6qGuqJ6EpXPR7Z6CFYQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dpp9hEu3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066732;
	bh=XaiNbRhTc3qpd9hs4gf5BvMFnyhVrLfLN/LwC1Wdx+k=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=btvgDeUExB2fn/qWKrQ7E4lwvf1ZcvMGNiPzPHMt/a2NXpLTJt6STsibg/vPTTtNe
	 6x/a9SvzvDUx6I17Kn5PJcXRGq8Vx4AX1SRxMmV5uJNkplDLNcK+iHZNn5fGGFkfK3
	 TqARlft9LbqnfssA1022pYfen/ytIEzw4vUfI2FuarWNS3mQVR5K0n8mZF2QAvd3oP
	 pzvTloiwTO4TJj9rgINdaBEm1bkqmJKJr5MTq9F1n+oaIjIq4A6bfY28uPaEhsiyeH
	 11/IQsOy5qM9QLUPTD4tffXV9JKzHoKwbtmrGg9ILi6H8ot8Qw4zZMtgc/+tBlaBL1
	 bmCaGicfZTEUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 67CB440C29;
	Wed, 23 Dec 2026 22:58:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7033E6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 55F6440C3A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eRIYuPFBP_Ti for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7A02840C24
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=dpp9hEu3
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7A02840C24
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:45 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIBxShthFSE1gVIDxPwii; Wed, 23 Dec 2026 23:58:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066725; bh=8+1UWmmZxrE7FftPepP4hqVqr+mDlAXoqTs+v2c2KPw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=dpp9hEu3hBh09bxmi/TPqSd1oA7dBQC6y2cTw/tllsjJIO2K71uJLmhvyleXe1+JI
 OKBs1/pb1Mc6v9x+53eeobFJxB1jU7E+04+yvdagrfAtNAiv3dIOyu4kNjMzNSg8X6
 z/CjoN+rvSWGvCNjJq8NIjQvz2kQfguOwxodEs7TE5omrBHqssbuE0Ja4yZeD+qUby
 Rphny9gkS97gvJD+kSRG1Qo6rZVNt3NIC1Y9/CWxrFq/izxqplzGTR41AiIw/CoHsJ
 UwLa73ogki0EXweYqfL+3wIq5iNJbCscha97GrNoVLbysAdkrGcSA6FcSF3qAmj6/u
 shtTBCgjnQbIg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?utf-8?q?Micka=C3=ABl?= Tansorier <mickael.tansorier@smile.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <20250422141943.51161-2-mickael.tansorier@smile.fr>
References: <20250422141943.51161-1-mickael.tansorier@smile.fr>
 <20250422141943.51161-2-mickael.tansorier@smile.fr>
Message-ID: <179806672510.962175.1548397009529066943@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEFBHQWki7Yi/2SqKtnOA4E+Y0zqO/RmSlb1RfAxioqWeLl5Qxp1rMA9ZIhG+Vv2B9iJxjHtqx1DBFTM6yigW7Ncxy/46F5xaINUwsCB+kGtDcTH37wf
 3cWk10VsUavYhnzmN9sgve6fLu0TtfpJaLIrKfARGmA1yEZlF0gmHHcUsoiX9m9bFrlrFHGqIsAtWEXyUmfWFeAzCOMya//nlOjPNIozyvookPLUldXyktYL
 lopuXJ5Tv/DxZ7hzGySacQWQbn3TGLiwnzTCdJFN7rs=
Subject: Re: [Buildroot] [PATCH 2/5] package/minetest-game: bump to version
 5.8.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWlja2HDq2wsCgo+ICtNSU5FVEVTVF9HQU1FX1ZFUlNJT04gPSA1LjguMAoKSSB0ZXN0ZWQg
dGhlIGJ1bXAgdG9nZXRoZXIgd2l0aCB0aGUgbGF0ZXIgcmVuYW1lIGluIHRoaXMgc2VyaWVzLiBU
aGUKc291cmNlIGhhc2ggcGFzc2VkIGFuZCBtaW5ldGVzdC1nYW1lIGluc3RhbGxlZCBnYW1lLmNv
bmYgaW4KL3Vzci9zaGFyZS9sdWFudGkvZ2FtZXMvbWluZXRlc3RfZ2FtZS4gSSBjaGVja2VkIHRo
ZSBpbnN0YWxsZWQgZmlsZXMKb25seS4KClJldmlld2VkLWJ5OiBHaXVsaW8gQmVuZXR0aSA8Z2l1
bGlvLmJlbmV0dGlAYmVuZXR0aWVuZ2luZWVyaW5nLmNvbT4KVGVzdGVkLWJ5OiBHaXVsaW8gQmVu
ZXR0aSA8Z2l1bGlvLmJlbmV0dGlAYmVuZXR0aWVuZ2luZWVyaW5nLmNvbT4KCkJlc3QgcmVnYXJk
cwpHaXVsaW8KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
YnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xp
c3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
