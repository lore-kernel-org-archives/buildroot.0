Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAE6606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j+WNR3DL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EFCD340B09;
	Thu, 24 Dec 2026 14:50:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JG4WqCMOuCoo; Thu, 24 Dec 2026 14:50:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 06F5440B71
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798123830;
	b=lA74vCwoihmDZpzklIf2uI668fbFUwewPwFWqeiqrSQ6Q/egM2i4AenO3PDDUc6SCW+e
	 04i6kd8PundmHqBjkjjvPn/3Dcj3AtAziKs3GvK8BRDi2DKsor/5UMcjFUZNcQLnKA5C6
	 snd8t6gDnz/kjkZc0gwGvT2REVap5HStV+h5O/YZjprPcqVij0SYbtCL1QQYbeK4jD3L0
	 XNICAtuhjlhQly1ZwSgs398JEJK0LIOAgm/XFKjhZayK596SlzgIRGx/UVtWekFJ4v1A6
	 wN5Vwgi0i47hUDlXtOP6zjnBb8UkKPXBg2giglnWagot6k55Xl/nG7Le56X2nc4eXnQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798123830;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9Nk5kbjxuCx6s3jjL+TncBiZOxfq47K925GC9fk6zmo=;
	b=ooNSyw3pexddf3n9nf063Z121AJyzcnCCrX0F1WgtTFHwz66ebW9anb3zgPXnCLNPF0v
	 ailueXq7K3D1ujJj7TcZSjlAWw7fGvKw4vtjvx1804xxhKcC4szO9Ge+wpiy2MzYscWXa
	 z7Bou3j99jZCOdSgvv+a0i7LE9xvjHuXAH/evU477NkUvySbCHn4oUBdMYw9RqYYrc+ZR
	 er85pVXyefApuLzJ8tH8LpV76x9/3l7w6LpZiH92bOccz2HZI9Ck8QmPrByW+cJUAqFJ4
	 AMC8cDjclXmAteRMwYeVy8o9hwXRzVGyVlEZsMh2yUvKfjY9LQ6sdTve48BoQ1a6Azw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798123830;
	bh=9Nk5kbjxuCx6s3jjL+TncBiZOxfq47K925GC9fk6zmo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=j+WNR3DLIOz4/cbwPKNjSbZ1SFLz1hsFjozZeZfrGVGLU98NyAginyY11JRJS/8GY
	 0rj82TEQIZ9SUSda1Ev7+vXBukKu4Movx//sc9oLkQ/HZSRXqezgz5fJgChV6mcCmt
	 ZQG5MjYMV2I/IQzgs1RX2lC2qtnfW/blpd2MT8mo6EBp/R4kzSlSXQrBd3SJooyHK8
	 Aeh3VWIXy6vOIxui0ACV+NCNcNW180GJNXEtfo52gGl8k9/cki4Hbt1H9HhQiNjbW1
	 Xr1iMchHyr73jrdXLMUzeH/mZT/hifhPc+0+o9xcYBrvmViQVqCqVkcMUg9KZxyPYq
	 KTkITSYZIcnLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06F5440B71;
	Thu, 24 Dec 2026 14:50:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 386EE75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:50:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1F1F981026
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:50:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J2otAG_5PCcN for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:50:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 38B9F80F4D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 38B9F80F4D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:50:26 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4792B1A1BE7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:50:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1D906604ED;
 Thu, 24 Dec 2026 14:50:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4534A102F1ED1; Thu, 24 Dec 2026 15:50:23 +0100 (CET)
Date: Thu, 24 Dec 2026 15:50:20 +0100
To: Andreas Ziegler <br025@umbiko.net>
Cc: buildroot@buildroot.org
Message-ID: <ay0xKLxJD2PNlKb-@windsurf>
References: <20261224115821.188474-1-br025@umbiko.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261224115821.188474-1-br025@umbiko.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/mpd: update version to 0.25.3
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 12:58:19PM +0100, Andreas Ziegler wrote:
> Minor bug fix release.
> 
> Version 0.25.3 change log: 
> 
> * protocol
>   - "sticker find": normalize filter URIs
> * archive
>   - use absolute URIs for files inside archives (fixes WavPack correction files)
> * decoder
>   - ffmpeg: skip broken frames instead of stopping playback
>   - ffmpeg: fix data race on the suffix list
>   - ffmpeg: fix inaccurate seeking in Ogg and Matroska files
>   - mad: apply negative ReplayGain from the LAME tag
>   - mad: parse the LAME tag of files encoded by FFmpeg (gapless playback)
>   - mad: fix skipping ID3 tags larger than 16 kB if libid3tag is disabled
>   - mad: skip frames whose sample rate differs from the first one
>   - mad: drop the encoder delay again after seeking to the start
>   - mad: drop the encoder delay of non-seekable streams
>   - mpg123: fix stop after a change of the sample rate or channel count
>   - mpg123: fix truncated end of songs
>   - wavpack: fix playback of files inside archives
>   - wavpack: pass tags from remote streams (e.g. ICY) to MPD
> * player
>   - fix spurious "Not seekable" error while the decoder is starting
>   - fix ignored seek to the beginning while the decoder is starting
> * output
>   - fix stalled output after "moveoutput" at the end of a song
> * queue
>   - fix biased "shuffle" command
>   - don't restart playback repeatedly when deleting a range with the current song
> * state file
>   - save after changing options (e.g. "repeat")
>   - fix ReplayGain mode "auto" after restoring random mode
> 
> Signed-off-by: Andreas Ziegler <br025@umbiko.net>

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
