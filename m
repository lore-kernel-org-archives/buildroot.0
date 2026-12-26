Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C91606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OudRj9QU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XQ1VL+pF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E8ABC80C7E;
	Sat, 26 Dec 2026 15:44:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sk1Zd4D8uB_c; Sat, 26 Dec 2026 15:44:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1BC2A80C6E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299863;
	b=YPe3Hyqqn+CIInYS0JPS/aDPbSJYJh+W1Lb1xdJ5gvlznqAwju/qTwb+cDG8xHp7idhP
	 uWtfARbRBA375pKZWLWeEGEitXKEqgPkHmRZ9HINfoLPCk5/oIcDEXl2e4V81rIRhJ35F
	 n6oyD7vn7jO266fyIEi9hdKJVYQskpEG+EP+sGidHfM+2fSBMyz2ov3M1lNaL/ZdiFIh6
	 ThDFohJsGZVspH49D+xuWEkVv4Nna5WiKjw5v/j17SHAtmlCnU82zXkMpBxA58FcClrCx
	 YidkthnNqAbWNhHJhQDTngbkY9BE1pryfMbLaYzH8NRW+1a8LAsqy2OxAeooR6KborQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299863;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ms7Yf2hzw8Mq9im9klG75adb4uSlniWhDxplyM1XKJ8=;
	b=fGjSWet3XY7dIo1U1kviL40KnWoH5bwCPbzdCZoRjO4Q9Vwkx3dXxd9tr1fwPiApvRAD
	 fV9r+wRz8Tvqhb4SXQdQILCUCCE9VTtYpOc+Lily19eJxBDcxQa0xjU2engcTMwnXIz5U
	 zPs9WzVUcCviH+Gl+4NNfs63SMmMeqWpoisAyOX81lE1bEO9UDFznseQ1HwQwuUHFD/fG
	 h615CWqGp/hPe3Io4ngyANZ6UBjxHZ0qX+esKIfNsd1LviWgWhgHTM9sT2zwM3ytSh+/z
	 OZCjXByp90u6W91p3CpQVAbGhxlokLYF9YiudLM0wiwHiSSKMUEH+qa9tfZ8zaY7mqA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XQ1VL+pF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299863;
	bh=ms7Yf2hzw8Mq9im9klG75adb4uSlniWhDxplyM1XKJ8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OudRj9QU26VXbHWcQC/Ad3lzR1Gj7GlLEkqsVq2xRSrrs7du9utMlP3pxHPHChU0K
	 rd5YB+QE/xr8hjUUWgvNiJtbn1YguUppNXr+aEbQtjt7Z6WgZ3PQZHVZ6L5Ic+y7C6
	 6zXc6uO4DVpZCk2wJtCvblDgVDuJFKZBeg23WqKnKdqk5iEtl0WTApqVoRwMkeWLRn
	 gVQ+kRQ0x5W14kS7lciYj6/7318rOg3qKMJWC2Q49X0bMDwBFgEpeaHRtqdvIOyB19
	 UMQNXlJSnl/RwiWCJt4FAJoI4E/cZqLDMyKZcFyb41AfMna0E4Qy79bYahUFDIXee/
	 NoyF1t8T8TzKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BC2A80C6E;
	Sat, 26 Dec 2026 15:44:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EF3D775
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EC73E80C67
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q8NO5nH4H7BM for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:44:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1150080A58
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XQ1VL+pF
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1150080A58
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:44:19 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTwRx8CT6ct6mhTwRxIZhM; Sat, 26 Dec 2026 16:44:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299859; bh=YI2Gyh8WtaqrmYoqxH8FQFFtXKIi7ISHB3K18gcOdug=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XQ1VL+pF4BsP4OScdoMrMq7Sx28fD62aF0b0eleGDagIlpEkOKzfLmmGYdqP4a35E
 GW4kjmy8h+eN1Q9/yCloXSuI3wr2xCzzKtCxKXWjW3Ulpp2UAcS80jxouFNyUwNGGN
 dIm7xDXQ4gMcLu3WGzp+KqLoYqekuO1bfCYv1I49RrIIs6b1yEL0MeLnBwCrmLK7MU
 k0KmqaVNYfof9UqN/q1Xsl2Zw/hnFDHYd3WQY5GSvXs0kGZ8I1lJkbPhTg9BsTlzQC
 uj/hct7MemHljXnN9inkIA0YLtnWNrhEW4PjzpE6zeLiZPb2sRiODsJrE1UmlDS0ra
 YVVR/CEY2KTfg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261111092555.840672-1-yegorslists@googlemail.com>
References: <20261111092555.840672-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:44:19 +0100
Message-ID: <179829985967.3125045.8253133419410894871@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMLrYjvhNA+zMkyuhZR2f1i7n+Dil0AwpevI0r6igZbhFg8j8WriMuMltrqDmTGryVXUYu/jie6Q0idQqpquBxngNyvPhW355P+Os7laEoMETT8VUKul
 dbLV/NS4Zh6dQM9Uazg1AFLDOXnePkSZfGhMkMz92KwhKHzyDpV8jaj9EojIObxQx88qfj7Nw6neaC4szBhXJS0Jh1hM+dEiPlCSGu3MuF3XQqHD16BR/R0p
 jO1BG3dZniP9BZR/5Na9l2XJcX+7KdgFIGKxSygNRP4=
Subject: Re: [Buildroot] [PATCH] package/libmad: bump to version 0.16.5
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

> +LIBMAD_VERSION = 0.16.5

I built both releases and ran mad_stream_init() and mad_stream_finish()
against each. On current master I'd place the three removed options
immediately below this heading in Config.in.legacy.

  comment "Legacy options removed in 2027.02"

I tried that with the old balanced and SSO options set. Both still
triggered BR2_LEGACY.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
