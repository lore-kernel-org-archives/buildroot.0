Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F20606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ap/z46j5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JpDEK0RK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1067060699;
	Sun,  6 Dec 2026 15:15:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9ZmkSgsWyUye; Sun,  6 Dec 2026 15:15:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4A58D6067B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796570131;
	b=KLevtQ/usuMx/1MC50w7M/ecorUgtm+M2MDvxaSDnSL3p6emkAjR/y/lGK/x/ctSBggt
	 kpXrRp1HkdiIzj42Ba9QgE3PWtGv3FA8NB+Imf87h3XNgwGcD91h65nRU5JyRjcDW0JjV
	 uQi54DB4MaCW2L3BWLB/XtwXHzrd3Pr2PFv4HCIAS+x0hIDZeYKInfRs3mtbiN+uIPYCf
	 ekPvRQ2CGYzygV305IVM7EVo13riNlAaO49HDQgWauIozifvClF0xcaxE0tbTR3tbmgIh
	 XT8R8otjRQvuNLaS1Kmf6ZzlaycJGBgIttqFiLzxbTE+rhoQbiIWonpwvgvttpJCi3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570131;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/YHWRP8JYTvuRnzKAjnngNVxp7Tve08clMqx3NedQOc=;
	b=Vpntdbalszn8+IgrTHzGW7e83y5rWk2fdQ/igfzMf+CdjPhRBMPxoUui7sxJvAqsmXB7
	 pq7ljeFy8xmlO5NDrs0VwV3Zmr5WD23VltZ/0EZDFHw+DK9E4MRBFhtyF1euHphJ9h9Uf
	 sFTiftJGIQeX02rahqOHWEa0yDcMN61fyWsS7Ygdf95Kdj75dut6g7B/EiVRcJswbzrAM
	 /ctqvQ1WGDY81FylfZBPJblOiGdeSs81vYpwag7QKIgr3dOA6RgQKx2dFA3+XFjorQtcd
	 Fihug4I1IgqFR2wPcc38j/yof/jcwW3bhpdgXrMTo/sw218xPd2tpA2h2vO9tzPL3fw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796570131;
	bh=/YHWRP8JYTvuRnzKAjnngNVxp7Tve08clMqx3NedQOc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Ap/z46j5SEO6urmvNHBS1RQ08Wtc6y0eYfRmPwSv5/XuJAQ962Je/awbzesjreBj6
	 gYu1Sg1tipaQVerzM7OJVNh6oYG3IHHW0IdlbTRIf3S0nz/At6liNVe1tri8aXC+2u
	 BAuPTqnMJ+3xa0rtdX3/2e4nAIPmfn0tZSoE7Ywbrhr+t6ou7DM6Xj9cjk+kVp/Svp
	 BgcIRUGJuHyxtPTMBK6meX3Jlqpf25zvu3KLBVhNw8FpMaZ9+BIDxJ5K1kizn1Zajv
	 nmlj7HbN78UtckZrmf2fcOGVTKJtRhBsTcZwc0UbbZJvs9MQv76pecjBiRKzw8OjTK
	 v8j9n8fHdzpTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A58D6067B;
	Sun,  6 Dec 2026 15:15:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C1A576B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8DDC48105C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5_q0wTWESwhP for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A08368102F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.106
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.106;
 helo=smtpcmd10106.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=JpDEK0RK
Received: from smtpcmd10106.aruba.it (smtpcmd10106.aruba.it [62.149.156.106])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A08368102F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:15:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aDxXx2tACW41baDxXx6ccs; Sun, 06 Dec 2026 16:15:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796570128; bh=PKAslfg7T8OsOn8C9g/z2170+S4yu9CwfydaoB0RwEA=;
 h=From:To:Subject:Date:MIME-Version;
 b=JpDEK0RKteUoUCSTzFg0jbi2HIG2KVEQgrqtyJR4PNJnvL08pGTd+7eIotK6DD6U1
 +S32qcDy8M897q9WWJfRWXCTYRx/WvXFGOkbrVJdCDsbT1RJVUztnioEQp5nqJzyGp
 XLnX7kPHfp0XeTqmKGS8Tr0gcELQKdSzx8/tZ7sQgUGyOiJabzcpZtxCwEcJ1F3IFr
 GyLj9OYbDypzYM7zF9i1Ibwzt+LHhO8CePH3XoNsaTWNE9ztYr34N3TrU12TlaEoX5
 96TQ2ZDeHeNGgv4dZSFm0w9oMTxIyPA91ofU6luJ8y7ILe7tZN4OMXaIK95L0ZdM0j
 6zfAP/2CtNgBA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sun,  6 Dec 2026 16:15:24 +0100
Message-ID: <20261206151527.3125829-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206151527.3125829-1-giulio.benetti@benettiengineering.com>
References: <20261206151042.2857855-1-giulio.benetti@benettiengineering.com>
 <20261206151527.3125829-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCsVynoVA1NQV39kwmgwGFLmcwuwtXDpYEBZhBRzZf8rFpGntnQaYIpFsTWdqrdtbgE84ge+rFMwb8GF5EReO5DoUjboPCwtRDu7dJ3kcY1M/DcJrODF
 zfCVi/eEIxKRqDajBjSyvt8onfCuzDRrrsxJ1hwI2aQsF+AwRF+AWiMSxBtXoBoNpXxi6zVghTX7EEltc04E5Hkz/FsfS60AiKlNGlXaDpda4Nk7irzb0Ayf
 Z8fFSdZGOMgFWjxXdTgxzIspsH+n8fzuvuKsRm+ZvvUff2SMVnXTe7OtGIQuG99YesUMSTwZtlbyTB0sLqBJCvwFpM2XHqYfu8NmSPWjle6rcWgKD3i6UIvh
 UYSfaF9zkjXdgDwOYR5XDEai24djZ+9JgGYL+4zfOYH0NPJzaIYS00NxigEVEKVm9ZG9YnPdRGr0eBafYRAyyX7rFXSzLSVnq7FOz7GCM89SPnvLNCNfBzg+
 zRUv0YEnO55VLhUfC6jjWKJ6redyAtwLSAgRGtwojpvp+0Xt1LswtSYu+nPZclM3CaP9JDJ/6fkoFWUJGBSsHmVGYBLOFrtmpwUFX7xxDdkapNcK3Ks/bCd8
 nbegjyHjltXdX9ajcO3xorWA3SYppbofEiZ/DijubE0gyCsnLTUQkivdAdIPtKTHoQ8VORB8RuR+yX57GEylHNPTTRqmDEvldtvcVuiiLCtWunBl6MRJoM/x
 BAShcQmt3gj5n8uMr0Z3Oirda1+UXuVYyHnGKAZtjJLmTa7/4ljmLsmtdXuz+a9j3f1tDoW+GvkJv4DZDWbsGXS3PFea7KS+UoL4frdpGbaAoiHaYFqdam4k
 llEHv+CMROUR1EgjRPNTsJDglvPqZjQWfnx+P5VRZ2isusNETy2hwNXNql4MaLP03PaHx1rSr8uSSQOD7jfhGwglPEl05Dpk2Tx20abFexOeaMaN0Yco1xO/
 ese40auRancgwqhV8K8rWUZub+WmvhuheoArscbHi5p6IVFFEoGKs7aquV2vEttPR7zMh98CzXPZ2hNGpWJmLl1pXrAc9fiWCXfFIEH0dJ6q4anV6AYVbXpO
 s+DvZsJ1k0ILa4/pt985PDOSrwigG/aW+cKSBcoNWJpwPnNaGlIiGw97pZPgFvmAjuz192KEd0ipIyGfKv8vDKNqhHraEGTldQSwwQOrdkbH+oFvAj/94Za4
Subject: [Buildroot] [PATCH 23/45] board/freescale/imx93-evk: set
 partition-type-uuid in genimage.cfg.in
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Alexey Brodkin <alexey.brodkin@synopsys.com>,
 Jan Havran <havran.jan@email.cz>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Gero Schwaericke <gero.schwaericke@posteo.de>,
 Romain Naour <romain.naour@gmail.com>,
 =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Bert Outtier <outtierbert@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marleen Vos <marleen.vos@mind.be>,
 David Lechner <david@lechnology.com>,
 =?UTF-8?q?Ga=C3=ABl=20PORTAY?= <gael.portay+rtone@gmail.com>,
 Damien Le Moal <dlemoal@kernel.org>, Ludwig Kormann <ludwig.kormann@ict42.de>,
 Pierre-Jean Texier <texier.pj2@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Julien Grossholtz <julien.grossholtz@openest.io>,
 Lothar Felten <lothar.felten@gmail.com>, Dick Olsson <hi@senzilla.io>,
 Dagg Stompler <daggs@gmx.com>, Martin Bark <martin@barkynet.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

check-package doesn't check this file, since it contains placeholders, but
the same rules apply:

 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to linux, which is what
genimage uses by default.

The generated image is not modified.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/freescale/imx93-evk/genimage.cfg.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/board/freescale/imx93-evk/genimage.cfg.in b/board/freescale/imx93-evk/genimage.cfg.in
index 10c52548cd..d76d154006 100644
--- a/board/freescale/imx93-evk/genimage.cfg.in
+++ b/board/freescale/imx93-evk/genimage.cfg.in
@@ -12,6 +12,7 @@ image sdcard.img {
 	partition rootfs {
 		offset = 8M
 		image = "rootfs.ext4"
+		partition-type-uuid = linux
 		partition-uuid = %PARTUUID%
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
