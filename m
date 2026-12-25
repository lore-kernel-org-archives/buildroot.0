Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DED606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 11:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MiLKF5Yw;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=C4aJNBye
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0579B80C0F;
	Fri, 25 Dec 2026 11:08:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bvuLYLzllTCp; Fri, 25 Dec 2026 11:08:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2912080AEA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798196888;
	b=k+eJiOJtGDuXoKs34cNyyZSVNvAEJHA+lFiLaUEBjWN8/I4AkQI4E4h9NPFv4PTvKbj7
	 NQEWheWU7psulBXVqZh+4OkqucrVgmutNlASQlvqroPPyj95MZ2/mu+cnrFdBz8pP3Jgb
	 TD+jXtxuGZI6pUwUXQ7Kpk0IT4U9zub00hX1Gl0waSdF3nWSxhk2WwPT9VSvblEPJ47ff
	 2FZhv0+kdL+pMP7uq3uwkxf6OUcW6s55B9m4pAnFeP2CwUP/ID1biOW6pLqSAS9xZ2emu
	 zn0uLkZVdAl/jfYV147gAJWnpPgAbQrp73QP2SwP89ICpnSB4cIggZOEjVOMxj7VG4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798196888;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=iMu/3N/Fo2zhpVmuaRq0iSlmkJAInMJ6jNr6mfGz6aU=;
	b=eeH2gPRd/FeF7SxNjrNArKWn3lLkRuQZQKXZULkOxo7pZDA52C+Hcz04Bf/21WBLknpJ
	 EL/xUs8P6lTFS2F0Swh4P162+MfYJSas/DumeeerlllnI4QsZN2AK9GyM2IqMj0kfnkQo
	 IuTtnIXUTsTaq1rRGXLz8jJUCUWoUAYHhC7YT2RS1b6iaS4Qu+qYJgpPxSn6jf/vXuUSl
	 C1IwTS3WoH2/xTM6zReXnO42WSxaSXIFS7QIgiomzEIpFS2Yr4stBBTEkaHWnvWEfwtJH
	 C4s3SE5l3eg2rdPgHiwwUzRRY14ePRHNn3aZuTwOzABEYL4yiMTwgvOen1okoLlk1CA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=C4aJNBye;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798196888;
	bh=iMu/3N/Fo2zhpVmuaRq0iSlmkJAInMJ6jNr6mfGz6aU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MiLKF5Ywm3G2h8AwYzgkr7nl/JyrxFCrp7rxeRI4cg+AWckpPiftjyQnTXQXe1DPn
	 1qjCdq8pVJH+bl2gTVpZT9wOjvqC4k479RUtmWKI+dpOvE7XXAXi25zqUYqWxkLyRO
	 UsqbhSLTrXeXFFZf5aQh7Rr3KI+dVT8IWPNHztnzJQOQfdeY7LSS8M/2X346jwzo3A
	 9PqrBPgDU0hLWmo0TnHulLKXjhRym5zkkmUTQy8ovBM3lZShk38V4MooW+Ie8u8Wn4
	 YN2+vyUQPL+MiDroW9g/qxCCisj55odnjj+wx6hvrDvN8zexn/z+Yi+WDSEMlGC85J
	 SZI4oIe9F6KZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2912080AEA;
	Fri, 25 Dec 2026 11:08:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 032603A4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 008E480B7D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UB7a6abIO0CL for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 11:08:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3D32980A54
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=C4aJNBye
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3D32980A54
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:08:03 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h39VxwAkyct6mh39VxEron; Fri, 25 Dec 2026 12:08:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798196881; bh=MUXP8cyW2m7OEUazY+4sw0Am2ydfRvkRIGOPBLzMPf4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=C4aJNByecNygqJHxHmY4fKcw+xljn1hwbjrKNu49lApO/caP/aq6/LzmkajfvJhVX
 30KZzvS/0shp7FgWSSy068/hghEorPQOwO4tKaBbUSFfGTk83PBDYpw6x3jdAcYhJT
 tm2z+3v3bhRT4JqjaNG24juhi5WJ0v/iqNf5oC6KsautFQ2D9FZV+mBXpl+pj0SpL5
 RWMt/6cFys6E9bbhT6NmuNM94WO6ycsYRrUP2mm6T78tGtYzJyyQok6XZ9e2hmE0pw
 9kWCekuRYZ8xUz+uoByqz3rFxnFrYEgS87OkMHXo6meVODe0Ben15CeXYibKqN3mX4
 yz9yG8qRZmRrQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: TIAN Yuanhao <tianyuanhao3@163.com>
Cc: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 12:07:49 +0100
Message-ID: <179819686951.2501686.12708832857218683296@benettiengineering.com>
In-Reply-To: <3ee7bfb4.2dea.1a2ab377eb1.Coremail.tianyuanhao3@163.com>
References: <20261008111307.4307-1-tianyuanhao3@163.com>
 <179806118337.1039469.17180848053195074822@benettiengineering.com>
 <3ee7bfb4.2dea.1a2ab377eb1.Coremail.tianyuanhao3@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPus00PXvLy0bSAKioLt1D+bpoZff9tRHQksds7d+jyKl9A2w6kAy7U6fKD4AMkudfn3rhvD5Hxkdq6M7X4MRcLLzudrrvZmPmB85zCx59i/SdYkt3P0
 W+O5yci0h424pD4IGZIsxBsH5atu6urWAzbxuHOuVJ9TNbdj6HnlCKPmR9pXX7xuSutBc0L+iXU8iVbH/a4KCSyI3REURQhRxhbt7IB3YX0IJpy+Asqujj/c
 a7HKp97zBm59fv4SNS5DDw==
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

> To verify locally, a custom seccomp profile that drops close_range from
> the default profile's allow list reproduces the hang without the patch.

Thanks, that helped. I ran host-fakeroot 1.37.2 in the reference container
with a seccomp profile that returns EPERM for close_range. Without the
patch "fakeroot id -u" hangs, with it the command returns 0. Both work
when close_range is allowed.

> Could we carry this small backport until fakeroot is bumped to 2.x?

Fine for me.

One small thing that can be fixed while applying: package/fakeroot now has
another 0001 patch, so this one should become
0002-faked-fall-back-to-close-loop-on-any-close_range-failure.patch.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
