Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F4F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qWV1Lefy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Uug4Wr3Z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 31D30608B9;
	Wed, 23 Dec 2026 21:50:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XE178ODPl4dI; Wed, 23 Dec 2026 21:50:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 47B1B60AB3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062622;
	b=NdLlGRryq/s+8UmNcHC3DQd8O9x5Kkt00QYjFk+RqCeySXBEycx1Zyfcz0oHzT/hY5m6
	 ptpTv/Ei6T4S08lsQ6JOUfiummRYq66CtPtDUxtDd1F6gDk00cqFR9UhXRs7yesxeZCPC
	 DG+36SVHxPsj9JTZ4gwymk/Adr/mdw1YFZo6ez6EMXzQU/P8AIMb+nkYyRhmldXGf9z93
	 RVUuCdILwZNdLdPXv3ZXeT3rBDfX6N05yltBhIIW3QyxT14wyYumXkybvPu2lp8oQsd2n
	 G6bniB++6F7r5o6/YSdaP/qN8dSmMb1aLJcuAHui9BnmpiwZmst/m9ATJ+0IccvC+Yw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062622;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=3rL8rD9JooThccaIQ8msUcbS5YYClDPv7FlE7suaZ5A=;
	b=jLtNXzNB04R9hzllD50JMwLB8+qCpuLCSHFxSoxdE/VSznGfrZIfl5JHJBFBedr7KPHW
	 8POuGYRW0JoijuUaSqQ6FZPoi1FpGc4bR5ePgbrC5vztbZL+EZ9KTEAj2RtEyqlOm0XyP
	 A/Xvm/cZh3pJWY3F3cNP1Q7Ne479MfIdDlosIEAKkHvUPVlFh9nDbb8w/t4e7j4HVEN8U
	 djkyj9iSOT6WGkfzrlpWlETfZnci3Ti3GzyBK7KE0m7+/KRv1Ba7Zj+8PFYpUcBKS99cL
	 Fsd1nrO88hOegcNAAejGl6oBAL1Lk578JuepXTxTMLptNxRgxqvrNl9CFd4ehAwo4Vg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062622;
	bh=3rL8rD9JooThccaIQ8msUcbS5YYClDPv7FlE7suaZ5A=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qWV1LefyGAeoTOB6UtGYGoo1+J5O5uzujwK0yAU6fZpTzwCG7SkAmLLyphBSc+Z1U
	 NMHb/onte06NKxGTG0iS/Hhguxkj0kVqLe33mFzZn60DDrxOAd5Opsz64MmqOURMuS
	 gFwmPSS5Ys0/5aT0W9CxtTjyh9HWopZPiUvpQnEsxB7f7ZWQbs+jooYQxQRtGvt0Hg
	 HJ7boo1BaG814sMwtw2JrcAENABUQlN1GFtgmal7hCRVfAwDQ9dcoyR//j489/YVF/
	 a1f0RebUudxe9/h5UIemvA6G5QBB1xN0+j63dLFG4KATy2/5nXnSfCpFsIYcLF/zsj
	 EKH0GDSaL+Xbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47B1B60AB3;
	Wed, 23 Dec 2026 21:50:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E31023F9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C722940B85
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vEdGQohuqj4g for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:50:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C63C440AE5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Uug4Wr3Z
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C63C440AE5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:17 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUDuxpeWNkTaPgUDvxQkSa; Wed, 23 Dec 2026 22:50:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062615; bh=CtzurGtFcyUWocTnpohuy0mXQA6ZemsNNTGiHnbfvQc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Uug4Wr3ZCm3NzcmGBA6yiltzAFvcIA+VqVESL8Vb8rczwwAdlV63q3ndrH2PQ4nyS
 Pfqt1D6X4/HRCWmVfIukxZ+sm+vUZI2TfkL+siYJXEhzHaMrct/WXhTcY1J1KuTcWN
 9JGGWBzxczLvJTD3jYkktIAMH7ut0Px7sjePiXdcaWUsiY31i/94A+nkU2ZekuzO4A
 1XuvK7mZhUb9BxaQDHYmTgPseGT7X7qUAhey7F07NEIeO4FCIErI2nKZfaWIrWoXsE
 00FdHcpxDE4bQ529D49A2GTEXhRcKedOHiQBnv8/xJRmUNVJrb6xNQHcHdQkX3nUzF
 wYgVl/Rj7gLcA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Romain Naour <romain.naour@smile.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <20250212222253.719983-1-romain.naour@smile.fr>
References: <20250212222253.719983-1-romain.naour@smile.fr>
Message-ID: <179806261552.1821916.15614174877170309179@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:50:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMRApHS9MA3CB5TeaFyTmUahIoEf2LzFg8H8O0wrCcEeB140tIwqwiQrH1dsTIKv8Ruj8XAVeigaINJoI3/eJIZ72zY3cDiKZrfu3DyOe2pY3oVgXQ4V
 ZXtD28r940aflC9RZP8rydCLyCvaAnpug6/P1r0fmV+V8vAr5qCh5jXkbqhV6ERXBOc9qBPkSNNDWt5UgdvWOPfoEEtgbMA6chAcfvf8dKov12/PhQPLNV6s
 UTgWWf97dnaeodkiCL0QGIuxPmMJjql6UAFD+LrxV7Y=
Subject: Re: [Buildroot] [RFC 1/2] support/download: curl: add --location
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

Hi Romain,

> +	default "curl -q --ftp-pasv --location --retry 3 --connect-timeout 10"

I exercised the curl backend with a local HTTP server returning a 302
followed by a 200. Master saved the redirect body. With this option the
output contained the body from the final URL. Following the redirect
also worked with --fail added for the error case discussed in 2/2.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
