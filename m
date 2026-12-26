Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92977606A320
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MjXJz+Vf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QdR+RySM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A8E6C6060D;
	Sat, 26 Dec 2026 15:43:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KePmOShCWGvx; Sat, 26 Dec 2026 15:43:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C503F60601
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299818;
	b=eVMvk3C/qtlJ4Og8Q7XXYsT90bPJVa7K53zN6LImCmlBqhbdSeEc2TXTQRPQUI0uhHvg
	 u4kBVgGEQkR+YUr5EmVZ4KFSbQF8cNixKh1q4iEEZT3r1CJiCaSQ4+XnNcAI+QMAdkC+7
	 yfmemGUUiB5YVvdpDNttR+H1d26+ICmc9uzWRrt/tHGK1fjXiNySfrq0ix1Xtqh6IPQwf
	 SeKIQ7UMV4PTN4FpbJkt9j062fNyAdqxyl+gJ2W3SpJ4ogtxAbpxhurQP4zBP3XlHXi1g
	 W6ZsUmiRge1hfd3KCJ5M8VK5SQ43ZcpLk4Bg2tVAimSo58lUlQyzMNfT3HsLnvX06sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299818;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=3E5IsgDLoIQcLdl3rbTnu3dasqlRyvNcjc//mTUwq9w=;
	b=TdFgbiL7orocn0Ml2yZLpedap9C0Ee20cw2HQKPiqBl79GDxIWzCXjC7h+408dGrA0fw
	 OxKt2Aff8EDYV6SJXwo2fev0AJxAQSfUyt51VhiGFS5Dri0lnLd24w9sDM8UlOVzVQZNn
	 yFJy3JaGOTO2dQaxHw+RJOrFvx0jVp+0hB/ozhQmOME8DUQqziLWqmnqiKmE3Mp9whAHo
	 9kpeNG5HzYg0hwUdawQdA0+p6/jeinsVw7acNx3iy0gcYavrXIrJy45K0fguSyqibi/RJ
	 Qw4OvJzVe4jdKl37sY3mNqcQPTfNBzTZHFf0etjDQo/z4A/nuBNgNahirfmgLhSlwkA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299818;
	bh=3E5IsgDLoIQcLdl3rbTnu3dasqlRyvNcjc//mTUwq9w=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MjXJz+Vf/uRy1HCQLEdD5546H++ffK6wFPCLHEEEvKfNcGddUO/WYTQ+VEvFugwJQ
	 iuUxYGgwlt4wKPrsIBvW+9NJTPVXiIB3QZceynrxxLG7hcHjmK51CCnKIo9yDv3iEt
	 8QMek4c2qw6wpvuUkJaHlkJRH1SMk1+NCnEO8Ocbq1Rd8fLQ9w3xmpUAH+xACzEENr
	 9mpPGfRGVg+aucOkX8EGJHVLkV5hEeZXNkFj68hwiB+60OHDXiqYyNSQsMMcC/CpD9
	 9MSbWdM4OYTx5NPXkg5uApNRGSR/VliedwEbZmL6bpeErCyq1Zpwkh1+YS54XIyeUe
	 /ehTp2c/WEd0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C503F60601;
	Sat, 26 Dec 2026 15:43:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D9F375
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 636A9400D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eyr99RyTVJ-T for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:43:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 414C540082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=QdR+RySM
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 414C540082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:33 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTvfxG93PbYILhTvgxhHvX; Sat, 26 Dec 2026 16:43:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299812; bh=qvMUpWO/2GsWB9TCnWICo0qgEI7UzwmXO985J2CdBEw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=QdR+RySMsMuVlqawU9p3dmBQZcaaruWQteShYHoh6HGPECNVnXOUAvxZE+mg69DH1
 N69/uw7eBPaXz8pgCEYMF3YTYRLYgaVLNPStrbdQVBvHAD/4Z6kmQsDz+nyGtXu0JA
 1AX5Ab1lWsBUuxBehSwLXKqazwaDlBMVo5AjH05oBSoAzgiSAwVjBcUDmfp/zJqUkF
 DWvLbg9aABGCZW38B/TvaTAZnxtwaqK13joCRmfFqNC5udyiVI/YPs64vAt0VZreJQ
 hNvKqqmJymgWGPg0WWSKgTEqUXrqx/87esKzmaInqj9akcWqzxkI+K8J6JxR/Af8Lz
 BHSuzg2Qb9wXA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261030120402.3171912-1-angelo.compagnucci@gmail.com>
References: <20261030120402.3171912-1-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 16:43:32 +0100
Message-ID: <179829981201.3125045.18071390329680298651@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEall8v9Gy4YZ1LScfCTfTd6J/nPolaKv8MDLXVYm6jztJVOz7Raxw1yIgNZQ0HJfqkR087fyqHQ6jILp/3zg/o8Sugt8+99GLFk1bWeNcTwUW0zMZkI
 gqeIgoytbLURZBLOflGRz+p4XkdwTa6QUARTQ41DoUreNYaKyhxOzxbnnRS9y/lTeH1S2mwO1GVNXnNhetcTWqbDgmfj9kueJThmg1CGjbKj/LtslCHG6Qun
 KMz95zsEFkq1UyllGmp3fee+l1x/1xAJx1MHmINlNVlb5g3idNKivZQbQ6Z6FIIX
Subject: Re: [Buildroot] [PATCH] package/mono: bump to version 6.14.1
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

Hi Angelo,

> +MONO_SITE = https://dl.winehq.org/mono/sources/mono

The WineHQ tarball passed the archive and license checks here.
package/mono/Config.in still points users to the old download site. I'd
update the last line of the help text while applying this.

  https://dl.winehq.org/mono/sources/mono/

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
