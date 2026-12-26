Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69205606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DAj6r6Ao;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bVnf2XQs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 42D40405A4;
	Sat, 26 Dec 2026 15:44:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VpfqwO8rDiJd; Sat, 26 Dec 2026 15:44:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 71E3E40556
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299864;
	b=aeKD8FiLtIUhT7RvcKUsRP+go0/Q9efLYx970bDGO3rQlrjqZ+qw2iTe6Yg+jaywHuUj
	 jyfRaE501S0Jma0uW+Hh3s73f1YoWjTjgVmyfPjvHrc5HmEgeElNAh2K/kNtMbu4zpDe1
	 msRNL01h7bHEHWG2viRjDebVZUCGIHSh3Lha8cf6xKDkTw91apJzQW4smWqUxiMi4/ZuL
	 Rd8GwfeQlm7gt238dGV+dur6dXI0MFhNSYamPDwnvCHarhiskzaeNnX8tILj4FkmKA7hn
	 zrY42NIlaLHlTpzRl7cm377C+tcD72pN0GEfUjSLiPEDHP98BofaSp0vqNQvGuRA2Gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299864;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=GW2Bc2aHHvP62WWp73V7jeNOWiCwScCTuXusoa5cqFY=;
	b=Y8SBhOU2IHz0yA3444xN1bs3MxE5UO6V55IpBgheMlzdl3j7xE6MQRHQywz8rqMZJ5Fp
	 LVmrLhMu5q7nb/0VnPP4p95jnvi47RbaLfceh/b0xADW1wv2I1Beg1wjDqtxvgwiWVO9N
	 YrVUAGRvS/gCdpcoyleF/weqPbWpFPNcNFN3t2oODFsUxrRO+eSLzYfEzI+z0ZuO6z3Q1
	 SpDA80aJPunNGNVIbzOvXypRlaUcCMUCdlXJvV054BL2Tt+SM2/OkY0ATmeIdAhP4khW1
	 Z6g6/6EeL0IV9y8kLD4ccRdLFwhxwN+KvXjOtPJRQUi78kg+1E2mjWoTCN2qlUFprrA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299864;
	bh=GW2Bc2aHHvP62WWp73V7jeNOWiCwScCTuXusoa5cqFY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DAj6r6AovKFZ/IaZLhmS1rf06ta9kXaL8UCbAYy2F0wlnJ7zCy/rNZgDYerO8GLjT
	 vxrVaxhNiXHMmCi1/JKNiswgZ/1jCeB7M8hd/U8yNTPBb7p9bWBg6ULdw7K7nYu3X1
	 daleVyIcot6amOULHYPDyrYPtB5spLy57TUrQk/P0R8/HAFDkgqRUgYHdOuSf/ut+I
	 daDccVz7kmdyuc/a4pgCiF7/cL9X9KXGYw19zP2Mp6cLMihaYBvxi/rxZR0gJPZ94Y
	 zHzyOxkD9KUhfgI3H8dfIui/FLX/4DTHt8vYT4o+hFe/X+3BAu1Lafti0x5R6ndjk0
	 +SQLN7tWPBdqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71E3E40556;
	Sat, 26 Dec 2026 15:44:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AD93A22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 934D5400D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h-6gGYWTp9nM for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org AF4F840082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bVnf2XQs
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AF4F840082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:20 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTwRx8CT6ct6mhTwSxIZhT; Sat, 26 Dec 2026 16:44:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299860; bh=WKOJHGuEdIg2AydpYcDChtbeuq4CvdxZL6S3wGh/xo4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=bVnf2XQswtGL90VwlUJdkUz4yyCX5ZT4/7vUrNf6s/3MdEJdigOlDWdZVokoyiecs
 BBruLTh2nL98vIOiwMpqpztc9zZhnFLs8HTFp8wh5YVk8KaEkKmdEQsVg88aHca1tJ
 sRcwXDJP/uVR1uYryuGjgcfk7DtOvXA8yM2iCdkyAt7JzHLlwoMM7aG0TDGs1e83eJ
 vB+KnMRDzYqgzsKm9zzFgcfOjbscIooA3lILzxJyOgGbfHCHT+gmGR2a1/5LQm48C+
 bxXEyHLyH58U+yx+x6LbJ/JykX5c8q6tPRZawLeHlXumM3vuzJn8NtQfNGhrHX/WaC
 bkekk9pPQvMUA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, robertroyrose@gmail.com
In-Reply-To: <20261111105616.1040501-1-yegorslists@googlemail.com>
References: <20261111105616.1040501-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:44:20 +0100
Message-ID: <179829986030.3125045.15633684775472609350@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJxikCZmqCPAoSw7HBSB19P5ykGc+ZT1uWcgsWVNtN27A2TyYjLOUrDllpv+MgohdXpO8/ee6+3v4JakEbZx2Mv+KIusxwBZuKToZ6K20gOGRFzaiRDV
 r9mCyC78yZWghovU+U+uPNagA//9IgWv7+XMXa6etuNAGfWDWUVu3ntuyTiUKbFdx4Tr0v03jsFkOEyE25yRjMiSMDZfTjlmhsMmn7EvRcQCmDP2YF5kD6rF
 a0swaiRKIiapD3bgLYltEPhsQ2faXORKL+3fAvQVk/WsYeXqIBSvzMVQjg+/xiQK3lH8Rv6OaZmKbO+BrE/RdQ==
Subject: Re: [Buildroot] [PATCH] package/grpc: install utf8_range_lib for
 host-grpc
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

> ++if(gRPC_INSTALL OR gRPC_BUILD_PLUGIN_SUPPORT_ONLY)

The patched CMakeLists.txt now reaches the utf8_range_lib install rule
in plugin-only mode. Could you include the result of running the
installed grpc_cpp_plugin from an external build directory with
--no-as-needed used at link time? That would catch a plugin that only
works while its build directory exists.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
