Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6851E606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JCG8UGgm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EcLoXy+v
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4250B405ED;
	Sat, 26 Dec 2026 15:45:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TMzJk9h5vSVT; Sat, 26 Dec 2026 15:45:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7121B405E3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299939;
	b=ezdoBOySlVmNtKSTKWu3INYce6uKJK1ZvLgYb588PtEau7tFdFmpBIwAWdTJ8exfHMJQ
	 H0+qL+9T1oNYp//oK2BYPpJd8+rsgTfl2zd3AU9Y/YxA7mkxAC1JLX5wUWpLCMcR9Zk8M
	 Rchxi37y6O6cpxHreVZxUNIoGSK50dzwT4kY1ugozs74AiPfkW/d/s4pr2ZOicUFL8aoV
	 2GSUGybj2dhczPqz7GHz1+zRNoKuLAEHCFmL4unHCUgnQle6gbLV6J969hgC34DdNdgI7
	 xItWLhkR6KSRHN/eQ4v24Aomleke8eaMLKWCeRJHyum016F/mjjLEfuZxCGCCF2++lg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299939;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=14QflCV3G9NOKgiEhJwFVCBhRCsCXdWRNgFYmJIw448=;
	b=khSbJpdDPHAKgBKugcmQotpAt2Z04JeggYB5Qy/Lvx5TqTW9iSfJWe/zQ7Mjfw6buBR/
	 2lq+6WVRs1YqDS0LLy4ebfGuwn66E+ZCbbJ698O717Lx+rkKON7W4gB4hYDs5cRPmx/rC
	 4VlznoJBAx5PeNkBeHzJaYszeQn6WFxICm72ug7uy1JqRLnp7F6QP7coo1yBTRdYTydvA
	 WiYGhZYPNsSZafP/FzPWhGRHc/ZYdCb/QVufEzoTY2OB97FL8EH0x7LTT4lqAzKQTuPbZ
	 kCRAvd+KdXO57DF5jq1MkvyILZfxfcz1gykrtPKd2AofpZArSueB/xz9pg0+XEfvdDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EcLoXy+v;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299939;
	bh=14QflCV3G9NOKgiEhJwFVCBhRCsCXdWRNgFYmJIw448=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JCG8UGgmXfu4I+whz2ackdkJ0X0jw4/vnu1k/0YP2ww8knF2ktaF64uQyLhN2rmTH
	 b0dpM2XMlLi1gLl/i2KJ24pFKLlugbxJxKEUhi8dNotzCY0tkgQZsLqOVRZsU4GIZt
	 hTkY0oT8+RcYbon5F6/NUjClQST450Y3OTZkEQPBzcG5Zh1rrQyzKWR7UXSDAvORVe
	 9gxbUzy2pIvdzydt2x4J0/L0gGi+S2ej7dgIOSf6WjVcAX2F1JvYEiao+0MeNwLK1O
	 6SMgqGRtLAQDJXkndwvZZ6SR3/tKF4kvkBvbSF4UbKgW8VBvTk3A1cpCrGFCtCpRNr
	 a/xvqO9nZFxmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7121B405E3;
	Sat, 26 Dec 2026 15:45:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C331A75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A9177405E3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cW4GZIqQNdqw for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CB5F9405B0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EcLoXy+v
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CB5F9405B0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:33 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxax8CuMct6mhTxdxIZvr; Sat, 26 Dec 2026 16:45:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299933; bh=6819fz/RvUZHvrh/+K4pLv2gTpynBVRXNFEUaNzjdkk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=EcLoXy+vM0gu7jxAx4RWWHAFW3hwrHPLDvXnWJ9rneUrIpaNNRiqU32lemR/OwqzP
 MWSGuaXNDdZriyD5OEIFl1WDcGQfjIrLFyJDm1AIKpRWUgVX/jhF4vuRNXGpbk4pq5
 4NLNL/r+kSixqjSb3voZG90WKprSWmJOrFIJdkha8DWGrMqwInuXQZaS1JZRqoD5Yd
 ZATZWdtTVC8iah6UO0xhClQfi/QCoQDcNQtzPgKp17cHlVfeLDpoI8SZvojiS5Gjeq
 /85DA2rYE5WD+HpUigTTh0O3neIR2j6apc8YfVOq6Jq+By2uFDxH+p659RYQnBJqFX
 Aj9sSh4bEX7+Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: gle8098mail@gmail.com
Cc: buildroot@buildroot.org, eric.le.bihan.dev@free.fr
In-Reply-To: <20261116141523.64979-1-gle8098mail@gmail.com>
References: <20261116141523.64979-1-gle8098mail@gmail.com>
Date: Sat, 26 Dec 2026 16:45:33 +0100
Message-ID: <179829993341.3125045.10028348089878469704@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNL7uxhFrRiaSWBeZyJTPiOSBbwHtvILZsgb+KTJ0gztJl0FVur8VEKc1Pu472W2htUOXzLBEW2XwPB+taLv2poBJh8EanCcd6pGouDmjVSxzHnbHV+5
 IKX93AV92GO48sijsw2lFB6lRQxS6YMrvd/viUOPsLOy3jSvkzQhZAoczIrb/IH8bWCvXuSHc6AuWpqgSKcfHht+tqJaVDXZJJO9fx7uxRJrbczeeuvmV7iG
 cUvp/FWWchmRpkkNoSvIphvM1HWL/1soWf3YRhDCTnOJyo20XMFBSCDApC5H3BeZE5jLYDAo1chv3qhsKAgDJw==
Subject: Re: [Buildroot] [PATCH 1/1] package/jemalloc: add option to enable
 heap profiling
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gleb,

> +JEMALLOC_CONF_OPTS += --enable-prof

I ran a small program against both x86-64 builds. With profiling off,
config.prof was false and prof.dump returned 2. With profiling on and
MALLOC_CONF=prof:true,lg_prof_sample:0, the same call wrote a heap_v2
profile. I didn't test the optional libunwind backend.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
