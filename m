Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D9C606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 00:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jyxdBiWH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2205080DC7;
	Wed, 23 Dec 2026 00:30:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tvViN3GtQT8o; Wed, 23 Dec 2026 00:30:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4308780DCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797985842;
	b=sq/A+ekw3eqZhZUeY/sqb8FcKo+ITEQp/ma6TdMOa7Q+TFPNAUP2dNEF3NMiTFAtc0pf
	 kNuTtCGxvlUbkwm/0ZgTlnoTiYTc3YSYS1DtygMIVvD9CDuIoFcNjL0+644rBgA2W+JBa
	 o6Xcbf5yKgCfG9ptuIUWteJjFpHqYKgUmhbx2OtJlfIkaChLa2ISOLnVCqAqRfiWV5qR+
	 8T7aUVTsvyCthRs9J5jcKzfPHAtLdQLY/xToponAGducbZgHw1L99sFfiZw5r4AiGUE+U
	 Ju6G1SZNKBtUJR0G1KqnC+juqHyGJTzK3kTN1CPvY91P3zk5Vhlz+QY2iS9MVZQ13rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985842;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Errors-To:Sender;
	bh=N3zqnh1Mqy5vAAtYJyxtIcv2oFpnXv/CWNyQoUQET8c=;
	b=sV5mAcIJPXbU34iEAirOzG8ngDByGEPqYueUlHa5ZgIkKSnxGwQtqXBQdMIp7Oct0/b5
	 K2cOSAPCY2PsCRUv1GWt1O5+/AJ5Rl3U2Bj9ltyARiV+9UCykajNV5n5ardqz+HOhDXap
	 amRhlSIvbQiLPFk0r7v2aPDoWfkjsaG8vGE0Y3E/G4yDSGqiMqDRE0k8STF0AN+caNiSs
	 oBtpo38Z1TwtYdu4ZQNM98KtBP2ia8/syX1fuBLb1wU9w422qdh5d7CfmcAur4LzFOgup
	 cUYBFoMqzJxIv+OGPUCPjK8r5dQF3KeTPGg38u8Sb9SV5NpQjMxcxUXQH3SV0/Xj+ng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797985842;
	bh=N3zqnh1Mqy5vAAtYJyxtIcv2oFpnXv/CWNyQoUQET8c=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=jyxdBiWHWY9UrEyY4v9VsktCXClwo30wxDWNrOg4/7qSo3CB1yQi8wj/4CewE6ExB
	 /7V431kdLWScuXJnbiVtyLFNPw1Wf5KEzzJzYQaHyPtU0FefdLquMVV6vnfheKgx03
	 GjfuBLqE25GjBeFa99RY1Uin+PtFGZg3fd//kI+XNouEnSmkLriQqgd8C8eO2SdoGR
	 hKzzOe+BQvQLma6YFY8HnQS8J7bD4kuomxOzvuiBjOZDZql5Uf0AKpLmcknt8/O6G0
	 qIe17G27pInwGPzQQgH4/WRXbEs/xzHG45lsgAdyO6HVO7vJ69U1zCIMUUv08j8u5i
	 EqwqU8hEYgRPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4308780DCA;
	Wed, 23 Dec 2026 00:30:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1779C105
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 00:30:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F15CB80DCA
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 00:30:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bjbEwWmSCZcW for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 00:30:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4FD2780DC7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4FD2780DC7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 00:30:38 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 1688E2C81CDD;
 Wed, 23 Dec 2026 01:30:37 +0100 (CET)
To: buildroot@buildroot.org,
 Ignacy =?utf-8?b?R2F3xJlkemtp?= <ignacy.gawedzki@green-communications.fr>
Date: Wed, 23 Dec 2026 01:30:25 +0100
Message-ID: <20261223003026.486105-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axwE4a2eTLybT3Pt@zenon.in.qult.net>
References: <axwE4a2eTLybT3Pt@zenon.in.qult.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] Makefile: fix setting of SOURCE_DATE_EPOCH
 with git.
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: multipart/mixed; boundary="===============3273973555581933516=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3273973555581933516==
Content-Transfer-Encoding: quoted-printable

On 12/11/26 15:17, Ignacy =3D?utf-8?b?R2F3xJlkemtp?=3D wrote:=0D
> Since 56cc6fa2c71eff27efcb66d60f254da04439ac18, GIT is no longer=0D
> defined globally after including package/pkg-download.mk.  Therefore,=0D
> when BR2_REPRODUCIBLE=3Dy, the command used to set BR2_VERSION_GIT_EPOCH=
=0D
> fails and SOURCE_DATE_EPOCH always falls back to BR2_VERSION_EPOCH.=0D
>=0D
> A working solution is to use $(call qstrip,$(BR2_GIT)) explicitly=0D
> instead.=0D
>=0D
> Signed-off-by: Ignacy Gaw=C4=99dzki <ignacy.gawedzki@green-communications=
.fr>=0D
=0D
I've added the explanation for the added if guard, with that applied to mas=
ter, thanks!=0D
=0D
Marcus=0D

--===============3273973555581933516==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============3273973555581933516==--
