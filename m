Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37433606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kcDa2uoL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=E5Ae0ouQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0B9D040C45;
	Thu, 24 Dec 2026 07:42:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J3tn4L9q3Cg1; Thu, 24 Dec 2026 07:42:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D7E3740C82
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098150;
	b=OoJnG8h3NFk+2heqRCjglFOoySW5u2E2T5dL8XA+Kg+gV5mWDZg0KZl6aDblN6hIGFFp
	 jOVlAb6ioR2gUURYtWJp3bGwxcIm8i9wf8a0CHUfhu/GWGdwzlbUUXcC4Cqyj4ojJDCtC
	 bGAm7m1920XWcY1CMW4AItwfV/GHA5RAk386yHymq2qMnjyDpb4ZStTWg8kfBrRn+i8s9
	 d1U5tuZJdIEzWEbI6faGKjDrUK/kHtrIolvUSNoreEdT0iQM2h/94C3Qmc+j76mnLvnC6
	 YKYUxn/3Gc1uDVP8xlxnuMXx1PoXwDvnQ75FxbBLud9X4BLNeUG/zGa1YAt7W8Op7lA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098150;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XAR4OxaJkEUBw5rlVrH3GhM0W2ZIY0FdSu013amaZvY=;
	b=ajjPePUcLnzH+BEH7RyjU3unGmxM5kcYyjCIdalCkQ1QLW0lcDy1HeX1bYOuZtbcLZNm
	 8HBAdtNw0dylxRwWTb23buNgTI9+bQ5tLkmNMko1aIlxwZ5hePYAfX5r4hGz9JvgLSpSV
	 bxaIzsaw20eYvFNjSM7sp0A6WZHdh7G7Q5fkCg4h0bNDi4S5UCWGneviHlF0TbfDnDyVF
	 cenq+J2uvAG5/oHGJRfrx9/Xn3MpjHERXbrF0RB3oV2fd45KbA8yMUDIwMs6KR5Xc4V4g
	 XbEuRtm38S3GkTQUYdaJAhMqso3DDBJRqZfok8xUFhsRiobSKxNWWLx2UuMDJHLl0uA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098149;
	bh=XAR4OxaJkEUBw5rlVrH3GhM0W2ZIY0FdSu013amaZvY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kcDa2uoLQYaNS9K0f7Kn6Y1wwxthB3NRKxSbLgbdIKpkdVWSRnCQr84LnIi/xmMaK
	 sEajG9xl0qUFqjfYeZf+OBtFEcS1vXaeE7/BVVBREdzDpC82Zj0qYbDWF1KYS/0apq
	 SEa6PWdLobG5yTcuZcpJES7KxxWqO7OBoyrcljwlHMUFMo+ybmsyuZkwHWvJQC7Ags
	 noNTMQdUFDS6lkOlYcLFIgsRgL+ry/jeVd/oKgNNgwEmdUTxtJfWQFEP+hzwf12+xQ
	 8f2aHP9HrBSgZB/vHv+/7YwnmC9nwcp+ML9dOEuey4ga/624U4pme0Okr6gHMXpHAX
	 k2SBjSa2jwdLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7E3740C82;
	Thu, 24 Dec 2026 07:42:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B6127D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9BF9B401F3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UHLWUQOOTbhG for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B57D04008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=E5Ae0ouQ
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B57D04008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:25 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdSyxJ2D1iOfWgdSzx6jbt; Thu, 24 Dec 2026 08:42:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098145; bh=G6uOE0alT8tSqdIDZxj/Qc/OXKiZgSIrmE20fPgxFVY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=E5Ae0ouQkQ11x1qd+0diqT8V/1PkI1VmytB60A8tq38/XN4dfNqnevsy8t2ckSfi/
 i1uOkH9/CmFUA2pojj9e4uIbgAXFWwk0XMU7MgFjG/Xlj86CUea30Gz0oB67gB/7Ey
 l6tr2VuPUTwzr+VvC95Ab2DVvzXg5TdxelECzVbdpvAmDbSQ0+jeD6ADrJhIRxCf2i
 eBiMpjtNA7VvzhBha++z0stMNZi/4SaGE8YJz/4g1YKyx3MBIdT68z44tu6jrJgoEm
 DaXvSJ3K3GuEyPCvPQ7q6RdCpWJ70vjrat//mftd6sPW8b4QwxEQhkVg8Sv1HNl1bC
 rv9Jm2m6NCqQQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Alexey Brodkin <Alexey.Brodkin@synopsys.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20240107000323.543754-1-abrodkin@synopsys.com>
References: <20240107000323.543754-1-abrodkin@synopsys.com>
Message-ID: <179809814535.598798.9689940203319390427@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfB6C2uGC0o6i55hdQ9twZgw4p2JDxVKzdYPmpunYOnWmfcMcfCSXbreSrz8ZqTRZlUAF7IHikMBelqj3jRO9wInluAadfcqJ8qY0aoSyySzGxi6CmoZ8
 P8fhmxAzgqn4zSXIhtfwwm4EaD+xLfBMwod+YOTSpStJjpdj8Y1e1nFa9UYNYQwlWcpWyClgsh+5mHK27RNik5sG5mhm14xo92OtGdXH0TWF9ue098ovSZFw
 +TQ9GB0OzY3/MTjaZTKRdMXrQZzBFMpsPVjwbgSrYsEfhh3f2G4Bg+mbv+q3Q9f3
Subject: Re: [Buildroot] [PATCH] ARC: Enable excution of ARCv2 defconfigs in
 simulation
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

> +BR2_LINUX_KERNEL_DEFCONFIG="haps_hs"

I rebased this onto snps_archs38_haps_defconfig and checked the selected
Linux 5.16 sources. haps_hs enables VIRTIO_NET and uses the haps_hs
built-in DTB. The existing haps_hs_smp enables SMP and uses haps_hs_idu.
Could we keep the FPGA configuration intact and provide a separate nSIM
defconfig or fragment for the single-core simulator? The QEMU example
adds virtio-net-device, but hs4x.props only lists a UART as a memory
device. Could you document how the simulator provides eth0 for DHCP? I
checked configuration and sources only. I could not boot nSIM or QEMU
ARC.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
