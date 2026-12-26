Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1780B606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mWihTvUV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E13706067A;
	Sat, 26 Dec 2026 22:50:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OhivGN2qcKDR; Sat, 26 Dec 2026 22:50:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 922E7605FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798325413;
	b=H/ulPK2deCKBPn1si9EYD90xBEzg2s3JlB/XpbY1xPSYI8YpQBoKjAlyv5au9bwUinkA
	 DGXZZfx3CLeklQhVtHO7vgWRvj/1EYYXIVar6ERDnzGxCx8wa78RIYyY0H465MDvLOb8v
	 PdLZs6hzlMzIqX7sFrzyVMyWsn3GiHWTgupId4JYRLH93PKFMHyIXa/xzCuM+cPsrAAuN
	 n95MDO5xRKwgPBd8Wam+Yaw1SPAQokyIeCuKVKCgUviUTAQks7lznA2aG6EDGkA7SSgEx
	 NIcESpGemXHYVu7Tx7KLZKEnH3aaOhkZVMRtp5OebfClMAX3YPp3c/kI7pACyek/7Lw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798325413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gWVNiC0olNQiey95CtsgROYHQjPxK++Qg4oihHoC4uY=;
	b=Ip/XoVQElOZ9tM7g5zPKgWts9HjN69hetCunFEzhFsPD6kIO4spUSeh9FoDFf5HkhNda
	 BPe8BE3/E+38/PrlRsocJa15S5ryCOO5I8AdoOYLUmVHfr/pwAVBe4pdBf/rfXPaaeoFx
	 eR6lRs08F9HIVvLfLzKU15qiX9u+3h72UfEHL41zgqXxJjXZn+yGULLEjBEWku9z2BnNN
	 4YYGQsPTrWhzyAgry9KHcJxdgUvYR3sJVdrWKTkF/k2yxXxHtRcUrfRWhmVFPEL6T3+j6
	 0vFOigM7uedonGe0SpKZ8BhmD8GgODoGYA3HP7l82hb2V0wz/LO3aMjDTpLDFe9XOTA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798325413;
	bh=gWVNiC0olNQiey95CtsgROYHQjPxK++Qg4oihHoC4uY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=mWihTvUVI6zFt+ZL4Lw2nSnInPztfdC5Fd5yMnoWzST5UcUvRKU+AB4XX/COlFq5P
	 1VpFXH5xvhNoY3Z/DbEqPxWQbgEsFxrgkc3we8xg2qcPg/qTBtMxgo9z/2X0t1Nmxa
	 MU7K8xRilMS3nyIrJoidEUT+GSztNGlZj+m8SclwHcTEHE+so854iF/uJnwZ7jz46j
	 +kGIqok7ZRdMEspB6rH/knzpAh+9XhWvIq9Hh3gQj3/vb+U0QrTL3hWDUi9H/iEW/s
	 c4HHCNPgLTazTiAo5OPPRm94BidQSHu9+MXW9SLhK/X2to5G6ESV8wABkD3O4zADt4
	 sNyRMV8K+93pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 922E7605FF;
	Sat, 26 Dec 2026 22:50:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 72A2743
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:50:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 641F940540
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:50:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OBNOlMNyB-JC for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:50:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DE86340547
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DE86340547
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:50:10 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 1AF02C072AF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:50:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2E3A8608A6;
 Sat, 26 Dec 2026 22:50:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1F46711550051; Sat, 26 Dec 2026 23:50:06 +0100 (CET)
Date: Sat, 26 Dec 2026 23:50:05 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Robert Rose <robertroyrose@gmail.com>
Message-ID: <azBEmddA8Qg0ERND@windsurf>
References: <20261111105616.1040501-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261111105616.1040501-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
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
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 11, 2026 at 11:56:16AM +0100, Yegor Yefremov via buildroot wrote:
> On build hosts whose linker does not default to --as-needed (e.g. Arch
> Linux), packages using the host grpc_cpp_plugin fail to build:
> 
>   PROTOC   collectd.grpc.pb.cc
>   .../host/bin/grpc_cpp_plugin: error while loading shared libraries: libutf8_range_lib.so.56: cannot open shared object file: No such file or directory
>   --grpc_out: protoc-gen-grpc: Plugin failed with status code 127.
> 
> Since grpc 1.76.0, grpc_plugin_support links with grpc's bundled
> utf8_range_lib. Our patch adding the gRPC_BUILD_PLUGIN_SUPPORT_ONLY
> option, used for host-grpc, was updated accordingly to build
> utf8_range_lib, but kept its installation disabled in this mode, while
> grpc_plugin_support and grpc_cpp_plugin are installed. As host-grpc is
> built as shared libraries, the installed libgrpc_plugin_support.so then
> depends on a library missing from $(HOST_DIR)/lib. With --as-needed,
> the dependency is dropped as the symbols are also provided by
> protobuf's libutf8_range, which hides the issue on most distributions.
> 
> Update the patch to also install utf8_range_lib in plugin support only
> mode, like grpc_plugin_support.
> 
> This issue has been present since commit 656fc0f78e ("package/grpc:
> bump to version 1.76.0"), which made the patch build utf8_range_lib
> without installing it. It therefore affects 2026.02 and later,
> including the 2026.02.x LTS branch.
> 
> Fixes:
> https://autobuild.buildroot.org/results/0b105f951e923ac1c8292a1655f6b87e73cb19de
> https://autobuild.buildroot.org/results/cdb4dba11d1cb2854184da3ebe2f5d82a4745e56
> 
> Fixes: 656fc0f78e9f225136a0161998b328902ca514d2 ("package/grpc: bump to version 1.76.0")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
