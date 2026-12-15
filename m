Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6061B606A31F
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 13:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zt1KgXa0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33DB1605F4;
	Tue, 15 Dec 2026 13:53:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id depil96dQgqP; Tue, 15 Dec 2026 13:53:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 29AC16087B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797342782;
	b=JHuHFXqs7LigjX6hbTTqfRutH6wrZBnT1pbr3GfS2FcIueuwKk5s3JwPUBwqpIcU+9ke
	 f9sqeoTp7ghVlDIlBn0TEoSrIQNAND09StsLNUhCdKt9mqJv2lI8qpP1loCm/osURkiab
	 P3jRk6B+wqwQuW/tUbEpcGW4sZrLGPD0B/TGYKLGlHABiwr4IzTLvmAYP+eT3Xr1PS9uc
	 FV3GqRJyV7pWxpco/DmFpB19NyA9lhuNHUXJ9j/MCRUhM7ynNnb6mUi8DU/0cb9zRkalS
	 sQ2eGCGL1JWC07Rv8x+m9+2h9tkPfMVhlm2z15P7GqS5UFRPaa7erxTVMr2enS4tWjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797342782;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Hs3j/hgVmaEXq+Qneug2Vkqa7cmERLBp0xrk/3GaGnc=;
	b=PUAGNF+8oKVcQiz65htmOwr2/2nfMgI/Q9NnRoTfEGMMUCD5b9Z3u3xtY5Ci3VxGyYdV
	 JDOogv77Y0ENukc53Y+S8NDw8MPWi5GDV3EqKTQaQr9m2rXrKcgwLaLgwET+fSE0qxm9A
	 7AgEMpwluQFutCB5DYNJiREYicjLmvNGmT7iD6xq0ow2FEHIVfjIHWsbHv4tjqh0Bm4B5
	 wXxnrhFAD55woG3XR0XRuRZM+HbjR+hXh+BP0r/3RuMMBSyTHtKZnVX4a0Q516VBK18AL
	 +i+eMi2lPePs8moJ7bhlF26fMosxvhPpkZLAUPYlfhFpIZ5rdzjOsH1rj8WAd2DhF/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797342782;
	bh=Hs3j/hgVmaEXq+Qneug2Vkqa7cmERLBp0xrk/3GaGnc=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=Zt1KgXa0nYkvVWoexeHc5lNgmeLzxs3FhHt673KXzg05RPCrrweumfP4Fv0+acS8k
	 LQusT+/TS3kH5ER04LsL5BjKhR7L4acehH5MKcvn4Eg0JCd3YAgv0WNe7OHmiryfVS
	 ailVwajT6G970pllft8GS41YqHqxk1l8WSKrOfbKBxJuxpzYef3nlNQLFanxPDEw3e
	 9HHi+xWXXVGNamN/p7wvJXvrjjMRlSuSHXDC2VQIRJWEX46Xvssw/NX0tAD88Dznhh
	 TC5LtO/if1Bv2vgJ3psH3zN1D+EN7FhOIH6yRIBs+KeRW6m2qHhDiZVQj/zaPYt3E5
	 lGTq3I8iJ8Atg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 29AC16087B;
	Tue, 15 Dec 2026 13:53:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 88B121A6
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:53:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6DF5240AAD
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:53:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y4xliolSFrpb for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 13:53:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 58C28405F3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 58C28405F3
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:52:58 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797342777; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:DTynqYOel3/lKgCPz7QZMceBd0lg
 8b5hZWhH468wRx4XZiYVbA7sgzVubcIPFlBAzGmDbCphrnseDsVsKIFSn0D4QlJAxSDxj/fjF1o
 8l3TA/GY3kInVdyp+5nxWLCJoqeW+vdnMCoNbGZgXj7crA56CeMk6cEz2Zp1iUMxSIZ+E2iXJKA
 rRdPyetQvDkLR5Gds4VBpSaJD7Ezq3CIvbyMaFIqbbty1EtTPIKDo/FsxonT5bTyp5JgAZgsA8O
 +/BcHU6b4CFSMnswUTNTYD8siqwOFAnBACY6mW2BnkpHVuTSmi7EpNSwY9+X95kpFGw+++iTyIE
 sD2Qj1UqEU8Now==;
Message-Instance: m=1; h=sha256: 8pssbT9yvuVIpWy29j6ojXoHIE33AiJ4f2Ubti0IWpE=:
 ZSfTLKwsaUDOeHAnkXUEmW8TYgCuWEfFEis6xGaNb2o=, sha512:
 uTI9/bHQJIWsK0Yi6V/zfYxF3dl89Lhd74I/S0C2twhFlvBk/XO54giXB+i8SpGGM6Lu+rW5Twn+RvUhUDOCVw==:
 iCkfPC1bN5/vCUV1oMCmTaYP84XZgbBMRPtK6yeMTpaQOxJWyvE9eN/CG/ZCpNeQ/xlIWTdbjX/x0vzFbyHRiA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MWigq-1xsrAl2bf6-00X1Cu; Tue, 15
 Dec 2026 14:52:55 +0100
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>, Fiona Klute <fiona.klute@gmx.de>
Date: Tue, 15 Dec 2026 14:52:44 +0100
Message-ID: <20261215135247.1198535-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:WmMo5rXIrCwX5ez9KbcOINBJKxqDt2wCNm+cxyNppwA6kSqYWEJ
 IiUsx5dB/mL1Ol4aNog6acN3dtjYbobWr21NvurJKE5nOoo4OceGyGPC2b6a1njrzb7SF0O
 a4t/gf1TYXRgP6CYKMZMOt0DV0pHhpKK6CaVBw4+O+MNcOCHgjKNXKj11vDK1eWGQGY+17z
 6I6BWBqmmXCf33xRHMoKw==
UI-OutboundReport: notjunk:1;M01:P0:9i75TeeyP5g=;A9zR9MybiC8TR8yZ1R70IaGNaEX
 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
 ci79Rmhx1dpXQ99nUZtEIc3N
Subject: [Buildroot] [PATCH 0/3] Make SDK archive reproducible
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With these three patches the SDK archive becomes reproducible. Note
that package/gcc uses

  --with-pkgversion="Buildroot $(BR2_VERSION_FULL)"

so when building from the git repository the commit (and possible
dirty status) must be exactly the same.

Tested with the config below.

Best regards,
Fiona

  BR2_ARM_FPU_VFPV4=y
  BR2_TOOLCHAIN_BUILDROOT_MUSL=y
  BR2_TOOLCHAIN_BUILDROOT_CXX=y
  BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
  BR2_REPRODUCIBLE=y
  BR2_INIT_NONE=y
  BR2_SYSTEM_BIN_SH_NONE=y
  # BR2_PACKAGE_BUSYBOX is not set
  # BR2_TARGET_ROOTFS_TAR is not set

Fiona Klute (3):
  Makefile: sort lines in sdk-relocs
  Makefile: build SDK archive in a reproducible way
  package/binutils: configure with --enable-deterministic-archives

 Makefile                     | 13 ++++++++-----
 package/binutils/binutils.mk |  2 ++
 2 files changed, 10 insertions(+), 5 deletions(-)

-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
