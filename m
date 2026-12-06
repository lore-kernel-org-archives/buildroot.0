Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34ADF606A321
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 17:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RPQq3IN4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RBPb6giE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1652C8100F;
	Sun,  6 Dec 2026 17:11:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m3e7OZTU50bX; Sun,  6 Dec 2026 17:11:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D704A810A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796577064;
	b=r6J/JpPicdCum0Q3yeU7N6lNOepWJVCqySR+SmytZzhBpsEDxZsQJjKU7JLDoojIppdg
	 Nnr5rvLOD6ykIT4VaE/WTi6WWqfeugWEh+JBChmEnw6cnWzj+CE3UgvUuxTUg+pY3VawW
	 OD6wblVRdFs/IA32K1bGvbbRub0xPhiD+HhxAy2CB+jEYLibbLqOjKUSRiDCd6G9nk4rC
	 xQxDg/olzJVzfJFpzQ/Wi0QeTCn51NSZgGRIaAm+rTf1/1DbTgJhE8r9TN1ZK0iq05hA0
	 C5quQAs/nucHYvmOeOpyGsLucWWorjBA0o+AEI54q0L0JWDuR7067DjijUr4Qc14q6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796577064;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=63oUsrjfIm1C7Y36JvXZ1fiz3i8God8KEHieYTriATQ=;
	b=PeL0b83+bOd4sPzrSLoEJqTF/VO96NWpSrOXt8a+kth+0qUDXHyMwjPVuko0S5yt8YVe
	 U6alLplX2GNZZGzv7ZSHUO3KdHl54aQAbmkkMFHw8x0BCTbCd40N8a7ZcNqoT9uFU6FbM
	 FQA6+jJgGod5w7Up5ZELIyia9wi49wStWOOcXXdZx1SfVP5k/yukWhDO/5igT6WqINsN8
	 otD+jFS4olVQ30hWheMTzM+fqvKAbbbWe14wUV8PbiguQbBzGN3LhJzt0yhyaQJ9+csXA
	 Yu/U1Qr9gB3+Go3srTbXiGjxjHHD1St5Yx/9Ptez05G4VD6TCIIxZEZzpYESqmhjWOg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796577064;
	bh=63oUsrjfIm1C7Y36JvXZ1fiz3i8God8KEHieYTriATQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RPQq3IN4oh3PvpdWSfdvxFZmPQ0VsDZAKpeHAFlyp0nQ2Sc0jhKgoCPIvI+XG5dXG
	 NaDv1vcLIDnu2GxAtRvncUe4Cd+2Yj1Uk753ButBV7U/CKhDhnGUJOWzyyvqTRkY4y
	 MTIwOwQ8U350t4a0t4iymXullxQgy1leko43K8L70s1zyfc5SiOdODTFCRuLO50d+u
	 ipVwsSbGpj0plZBwQCenXgWzT7t1B7YHS6hlYQpNMl4WqgdakGk3JlCs28GCWs3PKv
	 ePwCgrxgMYQGfERMEv3rnAtDqII4s0PsmT9XTISORRVUu4Hfl1KDmKvfvy+s2mClqX
	 qk0rvxj3pV9+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D704A810A4;
	Sun,  6 Dec 2026 17:11:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AAE732FF
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:11:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9CA8C4005F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:11:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aTY9C5k75jX1 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 17:10:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2750C40024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.101;
 helo=smtpcmd10101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=RBPb6giE
Received: from smtpcmd10101.aruba.it (smtpcmd10101.aruba.it [62.149.156.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2750C40024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:57 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aFlJx3luzW41baFlJx6pso; Sun, 06 Dec 2026 18:10:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796577057; bh=1/xJMu6pVrcFjufRIQICCavZNrakHUfbsQnp6Q/vnto=;
 h=From:To:Subject:Date:MIME-Version;
 b=RBPb6giEaSITZZl3j+QUYwMAoJpJR+Gn8fvVJx+jnf38US1KHD79nGtjFlcTKYx92
 QO5T9Q/1LhiGReMTS8auBZ9Nxg64qCpupqBagzMTy6Y/10FKaMK8+EPMBGjhNC2Zzv
 mepqfvR79rQKYRdrWrUAkr5f+JJx4i13pRG1C3LY7A+lFD6P7PF9GnsWlrDz1xgFEs
 Fghq5nHGIS4k/E/oIpw+nk5qpwLzCBquOW9n0SON3By1NaNpX+txdNMCcUMx/93CSb
 guA/zHSxp0QSu7PdEXKTLc49i92VVRV0N/WdZ8z712X2icxFoyz7e2P53TWAEm7lAI
 L1a36fqa/c/jg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
Date: Sun,  6 Dec 2026 18:10:56 +0100
Message-ID: <20261206171057.2068838-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
References: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCxws+Al6ECnZ0X00nlt0EMieEV7RlMoMgtBcWmpBmb6LKHamAfYJrGgIVnmDiKmAHj8ZeSWOsxmy/uRku22YTbyvCh9hyN8oBKxn7HXwsV23t4uoLi1
 KuWVVw6IgLC5Vd/JrHql5YIpCLBTVfuwqKTbEc8SQRNx3lTJvjN6858KIdQSNtImxH6y/VdgJvVV/te5xiqknYTlm9BBXeUIDKj23MuxIaGWtY0bN83fdDT3
 X1zMWtzRUhiMzoqrRwD7SQvFnJ7baBYjRaQYTO2KvOqj5DsXn8jjlu9XHq3FyZEpgyljPZBiWWnWcQbQ8BrjlWAzXFjvciXC0nszTi+OJmC+5UBbPNk4MXBR
 6QculUVf9zC1JSuzMDXImgZ7aoxCr3d1Rfu3Zsl8uX87PI1n5FQ=
Subject: [Buildroot] [PATCH v6 10/11] package/dotnet/aspnetcore-runtime-src:
 new package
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a variant of the ASP.NET Core runtime built from source. It is all
managed code, so it is built with the pre-built .NET SDK.

MSBuild needs some NuGet packages. They are all downloaded, and checked,
by Buildroot, and are the only package source of the build, so that it
doesn't need the network.

101 of the 132 libraries are built from source. The other ones
(Microsoft.Extensions.* and System.*) belong to the dotnet/runtime
repository, and are taken from the NuGet packages. The installed files
are the same as the ones of the pre-built runtime.

The ReadyToRun compiler (crossgen2) NuGet package is specific to the
host architecture, so only x86_64 hosts are supported.

On riscv64 and loongarch64, there is no official .NET runtime pack, so
the one built by dotnet-runtime-src is used, and the shared framework is
not precompiled: crossgen2 doesn't support these architectures.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
---
 .../aspnetcore-runtime-src.hash               | 116 +++++++++
 .../aspnetcore-runtime-src.mk                 | 242 ++++++++++++++++++
 package/dotnet/aspnetcore-runtime/Config.in   |  29 ++-
 3 files changed, 383 insertions(+), 4 deletions(-)
 create mode 100644 package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.hash
 create mode 100644 package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.mk

diff --git a/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.hash b/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.hash
new file mode 100644
index 0000000000..300d455521
--- /dev/null
+++ b/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.hash
@@ -0,0 +1,116 @@
+# Locally computed
+sha256  6ab692ab73e3c732e71c81130f5e508d08dd8bbcb3d0fa72c3105c7f52ee8027  aspnetcore-runtime-src-11.0.0.tar.gz
+sha256  4efc2a1ec72c30757e5622e11ee30e49e091829f49a06589bd60d4dc7daa50fc  MessagePack-CSharp-be938cda59c823ee4a672d45d1d7d642a3f34396.tar.gz
+sha256  cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  LICENSE.txt
+sha256  fe970484b338399def0b81b24d8a6005122d5c9f559a257c2ad22cbb83644cab  THIRD-PARTY-NOTICES.txt
+
+# NuGet packages, locally computed
+sha256  0aad37c8a5ac211d389b03ce6171023f9ff0271b357b2e9ce07cc028dd4763a6  microsoft.bcl.asyncinterfaces.11.0.0.nupkg
+sha256  8b6252f5a7170ef1c1e30aafba518b4b131a5c9186bb574653c64116469b8631  microsoft.bcl.cryptography.11.0.0.nupkg
+sha256  f3b9b2bab0bf8cc717d5fdf6d7aee3ec54e36d9e85bd41347acae161319cbd6b  microsoft.bcl.hashcode.6.0.0.nupkg
+sha256  d82687f3d2dc3ce5f227c813a90081ca086d4aeab9eff6dd74ee530e4ac4a48c  microsoft.build.framework.17.12.50.nupkg
+sha256  963941d000edcac364187948742153a7e4ea8530fefe0c917d0cd9e3445dce19  microsoft.build.utilities.core.17.12.50.nupkg
+sha256  0861306dde5750af16f57cfbfdddbc2faba6b06d188f61e820eaf34cabd7fcc7  microsoft.codeanalysis.analyzers.5.10.0-1.26365.3.nupkg
+sha256  04e7262f49eb37f454a188d99c763d5761a19a9d653ab2ce250b86ec732c463f  microsoft.codeanalysis.common.5.11.0-1.26420.103.nupkg
+sha256  c2a5af72a44286c6b871f11afbd97ce228f2b39ace0327219413bf8a9f9678d2  microsoft.codeanalysis.csharp.5.11.0-1.26420.103.nupkg
+sha256  b103d7505a641f7011129b9d0b9a592d47fc643691e12d0ec7a85e69d361693b  microsoft.codeanalysis.publicapianalyzers.3.3.3.nupkg
+sha256  702a66e52a5de1ff7a55a9f9c4a41527d8b88ee8c3a8c197a7aa774b802a4fcb  microsoft.dotnet.arcade.sdk.11.0.0-beta.26514.117.nupkg
+sha256  79fba712b014fbfbb60b95d9d4edd7dc22af7db1ed14a5d68260fdc8f295a4d8  microsoft.dotnet.build.tasks.installers.11.0.0-beta.26514.117.nupkg
+sha256  8d46945cad5b7017f945b95efc296195e5cf4a4faa5f0d2016c82537d2960a76  microsoft.dotnet.build.tasks.templating.11.0.0-beta.26514.117.nupkg
+sha256  62f80f1467b3fc2dcaae1483836536784f42267c807cca3cefeee0fe13bd4846  microsoft.dotnet.sharedframework.sdk.11.0.0-beta.26514.117.nupkg
+sha256  6b145aaecc0af00687747d4f1039b44d11273bda06023fd1efc1a911783c359e  microsoft.extensions.caching.abstractions.11.0.0.nupkg
+sha256  ba39f820f60e2316283c7eb7f8c5d0a05426d9b8d3afd6f05b2d1941b876f3ca  microsoft.extensions.caching.memory.11.0.0.nupkg
+sha256  ebbd6d1496707e76ec87ef53661d65416e93d152bbaf0afdc6e125b9056eea2f  microsoft.extensions.configuration.11.0.0.nupkg
+sha256  408e96ed0ec019c9ca54ef2b30c7ac9de91e6dc06628c5681d2a9761c18bd85b  microsoft.extensions.configuration.abstractions.11.0.0.nupkg
+sha256  26412d74b95c74fd56f79669d46f941858345f4caf1ab9b1db8a42a6b68c2dc9  microsoft.extensions.configuration.binder.11.0.0.nupkg
+sha256  677606b2d432a7703c29241d63751503a8d8696ecfd67e7a8bbf356828e9d5b6  microsoft.extensions.configuration.commandline.11.0.0.nupkg
+sha256  0e6d76ffd99bc82debf2c91060f6a053d3d6a101258683cd62be6ae411f70e1a  microsoft.extensions.configuration.environmentvariables.11.0.0.nupkg
+sha256  64db4d36fdcd3b3765116b922eb29e5face0f5b0e83dfb93a8ea27ade5fdc4f8  microsoft.extensions.configuration.fileextensions.11.0.0.nupkg
+sha256  d2405fb9dcfb8cc179b6e8909e28fda6cc2fa6ca340974fe9084e326c6465c79  microsoft.extensions.configuration.ini.11.0.0.nupkg
+sha256  6f8daadcabb8aaabe904163032aa0acca700fa09f25506ea64514ea8dd529406  microsoft.extensions.configuration.json.11.0.0.nupkg
+sha256  b40508e9d7619afb0d1499774a3d05342f18dc14efbebb46ce0cbb5525e687fe  microsoft.extensions.configuration.usersecrets.11.0.0.nupkg
+sha256  94393c981d400bf11b1115b8da8fcb269975c61a6a85a8b2f8d7ceafe25e5142  microsoft.extensions.configuration.xml.11.0.0.nupkg
+sha256  4c595155e5023f3704647db061665dbd9354c4edd09883f7748ec19f244363f5  microsoft.extensions.dependencyinjection.11.0.0.nupkg
+sha256  2bb9ba44ab003c647b323e2c8a632b2e2ed54d735346340e1ea7787eaf37f270  microsoft.extensions.dependencyinjection.abstractions.11.0.0.nupkg
+sha256  6d83692e5f443e3359a4a10a5892c9566bc1228540024fa70089840a703f85f6  microsoft.extensions.diagnostics.11.0.0.nupkg
+sha256  5d72e61da8a388bf195c6ce5eca8e7f0061f43c867a9d3a229522644e9f03565  microsoft.extensions.diagnostics.abstractions.11.0.0.nupkg
+sha256  d59a0e432f045a04a91d63219c5a6cf9a15c2e68f60a53a35a97d20cbc458b84  microsoft.extensions.fileproviders.abstractions.11.0.0.nupkg
+sha256  239211f582c848190f877429784e64ee406a8b2fbbcf25085ce3d7cfcb59eaa9  microsoft.extensions.fileproviders.composite.11.0.0.nupkg
+sha256  ddea7788afac7ba58730b1fc908f3bbadea380b169e7b1c29ae8d7b624f1a996  microsoft.extensions.fileproviders.physical.11.0.0.nupkg
+sha256  30bcc2204d9c27756662058e940c6e665d47e86b46deccaa5ad844791fede548  microsoft.extensions.filesystemglobbing.11.0.0.nupkg
+sha256  73ae5c3d33c85c5dc691670e990cc01cf20347f318fb62ea651fa6b17aea7184  microsoft.extensions.hosting.11.0.0.nupkg
+sha256  080be4fff71a2ed37df8ba7a25903dd5fba59dab2bbeb70e84d66a828058c361  microsoft.extensions.hosting.abstractions.11.0.0.nupkg
+sha256  0f292f4bd6b31b7c1105b4a0ccb7e0b4b8eb834ac4ee3a0337fa00051cba3d85  microsoft.extensions.http.11.0.0.nupkg
+sha256  a13d55cefd6b2578b8c5c40d59d8eda7b838c6e91e03f9fbbad775a6314586da  microsoft.extensions.logging.11.0.0.nupkg
+sha256  8bf2e244848021a81502e342d7ae282f60f04c9d57a8c4e2ea5219293941fc71  microsoft.extensions.logging.abstractions.11.0.0.nupkg
+sha256  d96e7ba2137fd2384c552ed581b0e91a52f59c92844dcc6ffef6d14116462a4f  microsoft.extensions.logging.configuration.11.0.0.nupkg
+sha256  283e98672d5d7e48a26da76d69008c65c83139dffe791dca0778e1b379f8a0ec  microsoft.extensions.logging.console.11.0.0.nupkg
+sha256  f2a6efff742220e590ef014e46ae6196cbd237ebb52d9070f1eadcb50aa6fa37  microsoft.extensions.logging.debug.11.0.0.nupkg
+sha256  db1b8354d0f474f33ee5ce912e9b4abe69fb8a9709515873b3e38c9884f5af71  microsoft.extensions.logging.eventlog.11.0.0.nupkg
+sha256  3e2678f10ef35d427891122aabf8d661c459517684a5459d994599a974b6fbf4  microsoft.extensions.logging.eventsource.11.0.0.nupkg
+sha256  bebcf8803968fdfe7643518f8d0d79c1d8ed6702f7bdf1d5f03fa6ba50919d34  microsoft.extensions.logging.tracesource.11.0.0.nupkg
+sha256  bf32112e786768ba6ed07f4a84ded2ce81d9d316e3c0f56a494f4f75e1f618a5  microsoft.extensions.options.11.0.0.nupkg
+sha256  fc12f796c30e883a261c81fc03c6f7b754e4c8b8f278be977c59d07391217b75  microsoft.extensions.options.configurationextensions.11.0.0.nupkg
+sha256  c5f70f9900435ad721ee396899b03cad132c19248030ac50d2291f5a3ff1f7fa  microsoft.extensions.options.dataannotations.11.0.0.nupkg
+sha256  9a50d36b575222def721c36babaeace2b0af6f6007671fae0ec9008a5ada3913  microsoft.extensions.primitives.11.0.0.nupkg
+sha256  c0c4f1d00a94fd1e6d3f4816444804a7c046796e60ca508caeee68389b265aaf  microsoft.internal.runtime.aspnetcore.transport.11.0.0-rtm.26514.117.nupkg
+sha256  5222303e533aa1e27baf757e65e8af3a67463b85bf8aef69c70d9af75e41422f  microsoft.net.illink.tasks.11.0.0.nupkg
+sha256  6785640385b6bd228065c5897fe7ea35ab1b56ee266a478a8011650ddfdfead3  microsoft.net.stringtools.17.12.50.nupkg
+sha256  7baad4d1f4b43687ed6a8f8ef4a68a53190148e648523167ab36de6b64975c8a  microsoft.netcore.app.crossgen2.linux-x64.11.0.0.nupkg
+sha256  71d5c46b014531d3226cb716e82b1a6e5434ac4a151a941d37ea34e1eb5e1c8e  microsoft.netcore.app.ref.10.0.15.nupkg
+sha256  277555976afd6822cdb6697220ebb97bd2b6bc008839e1a6dd29e1fd8d98c7f7  microsoft.netcore.app.ref.11.0.0.nupkg
+sha256  d2b0fc52a620efd32c94e876651bea174318be3a48bcfa93a75024b532d66808  microsoft.netcore.app.runtime.linux-arm.11.0.0.nupkg
+sha256  5d5340f091a793886dec25184261f51b3e41d7c4495804ae8f29627881d46790  microsoft.netcore.app.runtime.linux-arm64.11.0.0.nupkg
+sha256  ecb6b23be48fe2737535f675d81a0ac1305e2638e6b2841b777648a1beab823b  microsoft.netcore.app.runtime.linux-musl-arm.11.0.0.nupkg
+sha256  4266da03f82220904f20194596170dcf8a832a8185553eea41b031b74f2309be  microsoft.netcore.app.runtime.linux-musl-arm64.11.0.0.nupkg
+sha256  6616e01df5761f46e7515704f02397bba01adfc1f00dbdec47d4bd5cb27b2d9d  microsoft.netcore.app.runtime.linux-musl-x64.11.0.0.nupkg
+sha256  458f0a7e0de107e4c08b3f375b920cd9427bbb5463870187b5f8afff0eb8664f  microsoft.netcore.app.runtime.linux-x64.11.0.0.nupkg
+sha256  15e338d24b5c39b4099389cc612841eb51ff13c07bb4829f97d39b27420e7023  microsoft.netcore.platforms.1.1.0.nupkg
+sha256  b7355dbfcf7501ad551db93a894d83e36644397e0b6bd4cfc5f2d9cdbfa0a292  microsoft.netcore.platforms.11.0.0-rtm.26514.117.nupkg
+sha256  141a093f90c7645d101ccd312e6f727781c965540eb92a52280f95411a698441  microsoft.netframework.referenceassemblies.1.0.3.nupkg
+sha256  ee692a845743500910855d4c330ca6e9ef87c16e16f740e4474d187185d66e21  microsoft.netframework.referenceassemblies.net462.1.0.3.nupkg
+sha256  f64ca53c67ca65ce7cc85a8d29aefbb2da2672836731e1115e8cd62730dc5080  microsoft.win32.registry.5.0.0.nupkg
+sha256  b889a7a8adce48363830f1961b3fdda5164a8695e4f24724cbe3a72dee126367  microsoft.windows.cswin32.0.3.296.nupkg
+sha256  e83bf398dceb1957d698d24daa8a23f986beedb0109727a0ee99b229a525230b  microsoft.windows.sdk.win32docs.0.1.42-alpha.nupkg
+sha256  30cbd0a32553d79214f7710a678eab84ffe1cb1df0578e76bee1677fc39377ad  microsoft.windows.sdk.win32metadata.63.0.31-preview.nupkg
+sha256  251713165cd5fac0df81428fb67d283a7db949d362be685b4bcfb41dc028ceef  microsoft.windows.sdk.win32metadata.70.0.11-preview.nupkg
+sha256  79079a449d8f621052bcaf13039e411d1c1b77aec4a89cf04d96518d0a619617  microsoft.windows.wdk.win32metadata.0.13.25-experimental.nupkg
+sha256  3eb87644f79bcffb3c0331dbdac3c7837265f2cdf58a7bfd93e431776f77c9ba  netstandard.library.2.0.3.nupkg
+sha256  46ea2fcbd10a817685b85af7ce0c397d12944bdc81209e272de1e05efd33c78a  netstandard.library.ref.2.1.0.nupkg
+sha256  7e3a5ed0619c8bb20b946a62ab3d7c80ce5af45e056c9ab7902aee30d5d0467e  optimization.linux-x64.mibc.runtime.1.0.0-prerelease.26502.1.nupkg
+sha256  c30b3dd2c7e2f4cee4b823d692fd42118309b42ab1f5007f923d329a5b0d6b12  system.buffers.4.5.1.nupkg
+sha256  b00451e91d016fbec091ad1e361f3a7015e1d91d4047f7e48a74455b2a673d79  system.buffers.4.6.1.nupkg
+sha256  fb94b0cc60b6e141d068e9a48a778632c852dc7118fbf1a382d684d32c20823f  system.collections.immutable.10.0.10.nupkg
+sha256  17b3958ca370a6a6d487c95389d6ea256622e3bea7b2af67fba934f90551a37c  system.collections.immutable.8.0.0.nupkg
+sha256  d29493d541e0a5e13ac49ad87f947e53b0302251f7ad50b74a982e8a523f3008  system.componentmodel.annotations.5.0.0.nupkg
+sha256  c61963a9290d424f0332410e0526279fd9730921030eae323bdd748ada6daa21  system.configuration.configurationmanager.8.0.0.nupkg
+sha256  16e694e83a96da9e27e15038b10c0a37a87605433287cb464fc4d1f9e4597647  system.diagnostics.diagnosticsource.11.0.0.nupkg
+sha256  63cf6f072f30903a87f49d5de68403365714ebe6173d038023b2cd6d75605374  system.diagnostics.eventlog.11.0.0.nupkg
+sha256  4bfa5deb012efb78cd5afb550f182d530f58765523bd12d805fa3315326ef90b  system.formats.asn1.11.0.0.nupkg
+sha256  fb7cce527121f80f0882a146eef383415e8f60d0fc59509c425b38b43ecee2eb  system.formats.cbor.11.0.0.nupkg
+sha256  4437f27fa5a33dbee9e3c79630469bba2f96cb9e200dae670658c30f8fcda941  system.io.pipelines.11.0.0.nupkg
+sha256  dec0847f33b8823e4260672d97d657411461c00ada3107ec7bbcb32a845eeb91  system.memory.4.5.4.nupkg
+sha256  10f43da352a29fb2b3188e4edd4dcf5100194c8b526e4f61fe2e2b5623775a22  system.memory.4.5.5.nupkg
+sha256  26078aeb758c9ae985e8bf851f973026061da6a5eb4837204d0c2d2204c72955  system.memory.4.6.3.nupkg
+sha256  8a5eddaf9553fd058383fd1cba1fb812cdaef0b63fffeaaa898f416666314aeb  system.net.sockets.4.3.0.nupkg
+sha256  6ae5d02b67e52ff2699c1feb11c01c526e2f60c09830432258e0809486aabb65  system.numerics.vectors.4.4.0.nupkg
+sha256  2bc500a86dcb02f2032d6d877f9e2d6e9e4a79080e57239b4198679d4031f2c7  system.numerics.vectors.4.6.1.nupkg
+sha256  0af7074299fa40e6005ec3148bdca079c395c2c543608c2ae29521a72ade73dc  system.reflection.metadata.10.0.10.nupkg
+sha256  96764c52a44ee1161151e48ef07489f72047a851cb55b99e9f01d6908536d1a9  system.runtime.compilerservices.unsafe.4.5.3.nupkg
+sha256  6c41b53e70e9eee298cff3a02ce5acdd15b04125589be0273f0566026720a762  system.runtime.compilerservices.unsafe.6.0.0.nupkg
+sha256  5f6a7f53af3465f92beb6da873ebe0e496206c313313b98badee4355a6b25937  system.runtime.compilerservices.unsafe.6.1.2.nupkg
+sha256  318a65ebf6720ba8639b359121efa20e895d38c5b599f6f05ec76e0275c82860  system.runtime.interopservices.runtimeinformation.4.3.0.nupkg
+sha256  b9e486f989fcd9ebf1c86067138f4de03fa780e0c35e0a2b9e506d4373a6c39e  system.security.accesscontrol.5.0.0.nupkg
+sha256  a8ec961016cdaf7123c92f9eb451bcff331bb8f8c0f8ef9d8bbd7b24ff42c728  system.security.accesscontrol.6.0.0.nupkg
+sha256  9ce24fdef76641a600d3b4c8dfbdcebd95fab96b211138a9be2e4aa4bee8131a  system.security.cryptography.cng.5.0.0.nupkg
+sha256  6e431efff41c875c3b182dbb65fbc8b40ef7b70947c7babcbd8f388ec3f04033  system.security.cryptography.pkcs.11.0.0.nupkg
+sha256  7dbd296bdb10c4dfa6af4be75e0d4881bc78f4268ea92f860e44df58d6e852fb  system.security.cryptography.protecteddata.8.0.0.nupkg
+sha256  2ecfb0416c2c51ecfeb5eec4df930a09ea41453e86dde33d8723e012db2e562f  system.security.cryptography.xml.11.0.0.nupkg
+sha256  081390c25f6f78592b28ada853c24514488a221fe9f9a24efaaf5373643ff3d6  system.security.principal.windows.5.0.0.nupkg
+sha256  782293570ba60f4e7564472825c0d54469c8180b04bcaa5f1f7c9d2a5b87c66a  system.text.encoding.codepages.7.0.0.nupkg
+sha256  7e308b41cd4f456d08c7921995d8345cabfe2750ea3d27eef698ccc8d069edd1  system.text.encoding.codepages.8.0.0.nupkg
+sha256  158559041c95d986f68e09ae61791dc5615e14453fb9380a06ed638e7987e151  system.text.encodings.web.11.0.0.nupkg
+sha256  03f5c915d50d0d9601354c3e529e40965581866075bbbddf756b4164842a080d  system.text.json.11.0.0.nupkg
+sha256  317fa9c1eb5cab0b2d22055d8418a5d73e407a6b124c2fe84c970d01c51588da  system.threading.ratelimiting.11.0.0.nupkg
+sha256  1abc92c7517a021ead7e79d0b7f3c70be75bce0fac7cfe3b38e157d32245ff1a  system.threading.tasks.extensions.4.6.3.nupkg
+sha256  76fd0e366a2b90655fd15d557b0b79504197748358cb578fe3193f6d97bdd9aa  system.valuetuple.4.6.2.nupkg
diff --git a/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.mk b/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.mk
new file mode 100644
index 0000000000..6a0a3aa433
--- /dev/null
+++ b/package/dotnet/aspnetcore-runtime-src/aspnetcore-runtime-src.mk
@@ -0,0 +1,242 @@
+################################################################################
+#
+# aspnetcore-runtime-src
+#
+################################################################################
+
+ASPNETCORE_RUNTIME_SRC_VERSION = $(DOTNET_VERSION)
+ASPNETCORE_RUNTIME_SRC_SITE = $(call github,dotnet,aspnetcore,v$(ASPNETCORE_RUNTIME_SRC_VERSION))
+ASPNETCORE_RUNTIME_SRC_LICENSE = MIT, Apache-2.0, BSD-2-Clause, \
+	BSD-3-Clause, others
+ASPNETCORE_RUNTIME_SRC_LICENSE_FILES = LICENSE.txt THIRD-PARTY-NOTICES.txt
+ASPNETCORE_RUNTIME_SRC_CPE_ID_VENDOR = microsoft
+ASPNETCORE_RUNTIME_SRC_CPE_ID_PRODUCT = asp.net_core
+ASPNETCORE_RUNTIME_SRC_PROVIDES = aspnetcore-runtime
+ASPNETCORE_RUNTIME_SRC_DEPENDENCIES = host-dotnet-sdk-bin
+
+# Git submodule, not part of the source archive
+ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_VERSION = be938cda59c823ee4a672d45d1d7d642a3f34396
+ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_SOURCE = MessagePack-CSharp-$(ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_VERSION).tar.gz
+ASPNETCORE_RUNTIME_SRC_EXTRA_DOWNLOADS = \
+	$(call github,aspnet,MessagePack-CSharp,$(ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_VERSION))/$(ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_SOURCE)
+
+# NuGet packages needed by the build, as name/version. They are all
+# downloaded (and checked) by Buildroot, so that the build doesn't need
+# the network. To update the lists, build without NuGet.config override
+# and look at the packages and the sources in the .nupkg.metadata files
+# of the NUGET_PACKAGES directory.
+ASPNETCORE_RUNTIME_SRC_NUGET_PACKAGES = \
+	microsoft.bcl.asyncinterfaces/11.0.0 \
+	microsoft.bcl.cryptography/11.0.0 \
+	microsoft.bcl.hashcode/6.0.0 \
+	microsoft.build.framework/17.12.50 \
+	microsoft.build.utilities.core/17.12.50 \
+	microsoft.codeanalysis.publicapianalyzers/3.3.3 \
+	microsoft.extensions.caching.abstractions/11.0.0 \
+	microsoft.extensions.caching.memory/11.0.0 \
+	microsoft.extensions.configuration/11.0.0 \
+	microsoft.extensions.configuration.abstractions/11.0.0 \
+	microsoft.extensions.configuration.binder/11.0.0 \
+	microsoft.extensions.configuration.commandline/11.0.0 \
+	microsoft.extensions.configuration.environmentvariables/11.0.0 \
+	microsoft.extensions.configuration.fileextensions/11.0.0 \
+	microsoft.extensions.configuration.ini/11.0.0 \
+	microsoft.extensions.configuration.json/11.0.0 \
+	microsoft.extensions.configuration.usersecrets/11.0.0 \
+	microsoft.extensions.configuration.xml/11.0.0 \
+	microsoft.extensions.dependencyinjection/11.0.0 \
+	microsoft.extensions.dependencyinjection.abstractions/11.0.0 \
+	microsoft.extensions.diagnostics/11.0.0 \
+	microsoft.extensions.diagnostics.abstractions/11.0.0 \
+	microsoft.extensions.fileproviders.abstractions/11.0.0 \
+	microsoft.extensions.fileproviders.composite/11.0.0 \
+	microsoft.extensions.fileproviders.physical/11.0.0 \
+	microsoft.extensions.filesystemglobbing/11.0.0 \
+	microsoft.extensions.hosting/11.0.0 \
+	microsoft.extensions.hosting.abstractions/11.0.0 \
+	microsoft.extensions.http/11.0.0 \
+	microsoft.extensions.logging/11.0.0 \
+	microsoft.extensions.logging.abstractions/11.0.0 \
+	microsoft.extensions.logging.configuration/11.0.0 \
+	microsoft.extensions.logging.console/11.0.0 \
+	microsoft.extensions.logging.debug/11.0.0 \
+	microsoft.extensions.logging.eventlog/11.0.0 \
+	microsoft.extensions.logging.eventsource/11.0.0 \
+	microsoft.extensions.logging.tracesource/11.0.0 \
+	microsoft.extensions.options/11.0.0 \
+	microsoft.extensions.options.configurationextensions/11.0.0 \
+	microsoft.extensions.options.dataannotations/11.0.0 \
+	microsoft.extensions.primitives/11.0.0 \
+	microsoft.net.illink.tasks/11.0.0 \
+	microsoft.net.stringtools/17.12.50 \
+	microsoft.netcore.app.crossgen2.linux-x64/11.0.0 \
+	microsoft.netcore.app.ref/10.0.15 \
+	microsoft.netcore.app.ref/11.0.0 \
+	microsoft.netcore.platforms/1.1.0 \
+	microsoft.netframework.referenceassemblies/1.0.3 \
+	microsoft.netframework.referenceassemblies.net462/1.0.3 \
+	microsoft.win32.registry/5.0.0 \
+	microsoft.windows.cswin32/0.3.296 \
+	microsoft.windows.sdk.win32docs/0.1.42-alpha \
+	microsoft.windows.sdk.win32metadata/63.0.31-preview \
+	microsoft.windows.sdk.win32metadata/70.0.11-preview \
+	microsoft.windows.wdk.win32metadata/0.13.25-experimental \
+	netstandard.library/2.0.3 \
+	netstandard.library.ref/2.1.0 \
+	system.buffers/4.5.1 \
+	system.buffers/4.6.1 \
+	system.collections.immutable/10.0.10 \
+	system.collections.immutable/8.0.0 \
+	system.componentmodel.annotations/5.0.0 \
+	system.configuration.configurationmanager/8.0.0 \
+	system.diagnostics.diagnosticsource/11.0.0 \
+	system.diagnostics.eventlog/11.0.0 \
+	system.formats.asn1/11.0.0 \
+	system.formats.cbor/11.0.0 \
+	system.io.pipelines/11.0.0 \
+	system.memory/4.5.4 \
+	system.memory/4.5.5 \
+	system.memory/4.6.3 \
+	system.net.sockets/4.3.0 \
+	system.numerics.vectors/4.4.0 \
+	system.numerics.vectors/4.6.1 \
+	system.reflection.metadata/10.0.10 \
+	system.runtime.compilerservices.unsafe/4.5.3 \
+	system.runtime.compilerservices.unsafe/6.0.0 \
+	system.runtime.compilerservices.unsafe/6.1.2 \
+	system.runtime.interopservices.runtimeinformation/4.3.0 \
+	system.security.accesscontrol/5.0.0 \
+	system.security.accesscontrol/6.0.0 \
+	system.security.cryptography.cng/5.0.0 \
+	system.security.cryptography.pkcs/11.0.0 \
+	system.security.cryptography.protecteddata/8.0.0 \
+	system.security.cryptography.xml/11.0.0 \
+	system.security.principal.windows/5.0.0 \
+	system.text.encoding.codepages/7.0.0 \
+	system.text.encoding.codepages/8.0.0 \
+	system.text.encodings.web/11.0.0 \
+	system.text.json/11.0.0 \
+	system.threading.ratelimiting/11.0.0 \
+	system.threading.tasks.extensions/4.6.3 \
+	system.valuetuple/4.6.2
+
+# The runtime pack of the target. When there is no official one, it is
+# the one built by dotnet-runtime-src.
+ifeq ($(BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS),y)
+ASPNETCORE_RUNTIME_SRC_NUGET_PACKAGES += \
+	microsoft.netcore.app.runtime.$(DOTNET_RID)/$(ASPNETCORE_RUNTIME_SRC_VERSION)
+else
+ASPNETCORE_RUNTIME_SRC_DEPENDENCIES += dotnet-runtime-src
+ASPNETCORE_RUNTIME_SRC_LOCAL_NUGET_PACKAGES = \
+	$(STAGING_DIR)/usr/share/dotnet/nuget/Microsoft.NETCore.App.Runtime.$(DOTNET_RID).$(ASPNETCORE_RUNTIME_SRC_VERSION).nupkg
+endif
+
+# Packages that are only available from the .NET build feeds
+ASPNETCORE_RUNTIME_SRC_NUGET_DOTNET_ENG = \
+	microsoft.dotnet.arcade.sdk/11.0.0-beta.26514.117 \
+	microsoft.dotnet.build.tasks.installers/11.0.0-beta.26514.117 \
+	microsoft.dotnet.build.tasks.templating/11.0.0-beta.26514.117 \
+	microsoft.dotnet.sharedframework.sdk/11.0.0-beta.26514.117
+ASPNETCORE_RUNTIME_SRC_NUGET_DOTNET_TOOLS = \
+	microsoft.codeanalysis.analyzers/5.10.0-1.26365.3 \
+	microsoft.codeanalysis.common/5.11.0-1.26420.103 \
+	microsoft.codeanalysis.csharp/5.11.0-1.26420.103
+ASPNETCORE_RUNTIME_SRC_NUGET_DOTNET11_TRANSPORT = \
+	microsoft.internal.runtime.aspnetcore.transport/11.0.0-rtm.26514.117 \
+	microsoft.netcore.platforms/11.0.0-rtm.26514.117 \
+	optimization.linux-x64.mibc.runtime/1.0.0-prerelease.26502.1
+
+# $(1): feed base URL, $(2): packages, as name/version
+ASPNETCORE_RUNTIME_SRC_NUGET_URLS = \
+	$(foreach p,$(2),$(1)/$(p)/$(subst /,.,$(p)).nupkg)
+
+ASPNETCORE_RUNTIME_SRC_DNCENG = https://pkgs.dev.azure.com/dnceng/public/_packaging
+
+ASPNETCORE_RUNTIME_SRC_EXTRA_DOWNLOADS += \
+	$(call ASPNETCORE_RUNTIME_SRC_NUGET_URLS,https://api.nuget.org/v3-flatcontainer,$(ASPNETCORE_RUNTIME_SRC_NUGET_PACKAGES)) \
+	$(foreach f,dotnet-eng dotnet-tools dotnet11-transport,\
+		$(call ASPNETCORE_RUNTIME_SRC_NUGET_URLS,$(ASPNETCORE_RUNTIME_SRC_DNCENG)/$(f)/nuget/v3/flat2,$(ASPNETCORE_RUNTIME_SRC_NUGET_$(call UPPERCASE,$(f)))))
+
+define ASPNETCORE_RUNTIME_SRC_EXTRACT_MESSAGEPACK
+	mkdir -p $(@D)/src/submodules/MessagePack-CSharp
+	$(call suitable-extractor,$(ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_SOURCE)) \
+		$(ASPNETCORE_RUNTIME_SRC_DL_DIR)/$(ASPNETCORE_RUNTIME_SRC_MESSAGEPACK_SOURCE) | \
+		$(TAR) --strip-components=1 -C $(@D)/src/submodules/MessagePack-CSharp $(TAR_OPTIONS) -
+endef
+ASPNETCORE_RUNTIME_SRC_POST_EXTRACT_HOOKS += ASPNETCORE_RUNTIME_SRC_EXTRACT_MESSAGEPACK
+
+# Use the host .NET SDK, and only the NuGet packages downloaded by
+# Buildroot: restoring any other package fails.
+define ASPNETCORE_RUNTIME_SRC_CONFIGURE_CMDS
+	$(SED) '/"sdk": {/,/}/s/"version": "[^"]*"/"version": "$(DOTNET_SDK_VERSION)"/' \
+		$(@D)/global.json
+	rm -rf $(@D)/buildroot-nuget
+	mkdir -p $(@D)/buildroot-nuget
+	cp $(foreach u,$(filter %.nupkg,$(ASPNETCORE_RUNTIME_SRC_EXTRA_DOWNLOADS)),\
+		$(ASPNETCORE_RUNTIME_SRC_DL_DIR)/$(notdir $(u))) \
+		$(ASPNETCORE_RUNTIME_SRC_LOCAL_NUGET_PACKAGES) \
+		$(@D)/buildroot-nuget/
+	printf '%s\n' \
+		'<?xml version="1.0" encoding="utf-8"?>' \
+		'<configuration>' \
+		'<packageSources>' \
+		'<clear />' \
+		'<add key="buildroot" value="$(@D)/buildroot-nuget" />' \
+		'</packageSources>' \
+		'</configuration>' \
+		> $(@D)/NuGet.config
+endef
+
+ASPNETCORE_RUNTIME_SRC_DOTNET_BUILD = \
+	cd $(@D) && $(HOST_DOTNET_SDK_BIN_ENV) \
+		DOTNET_CLI_HOME=$(@D)/buildroot-home \
+		NUGET_PACKAGES=$(@D)/buildroot-packages \
+		$(HOST_DIR)/bin/dotnet build
+
+# - BuildNodeJS: the JavaScript files are not part of the shared
+#   framework
+# - DotNetFinalVersionKind: use the release version, without suffix
+# - EnableSourceLink, EnableSourceControlManagerQueries: the source is
+#   not a Git repository
+# - NuGetAudit: needs the network
+ASPNETCORE_RUNTIME_SRC_DOTNET_OPTS = \
+	-c Release \
+	-maxcpucount:$(PARALLEL_JOBS) \
+	-nodeReuse:false \
+	-verbosity:minimal \
+	-p:BuildNodeJS=false \
+	-p:DotNetFinalVersionKind=release \
+	-p:EnableSourceControlManagerQueries=false \
+	-p:EnableSourceLink=false \
+	-p:NuGetAudit=false \
+	-p:TargetArchitecture=$(DOTNET_ARCH) \
+	-p:TargetOsName=$(DOTNET_OS) \
+	-p:UseSharedCompilation=false
+
+# The crossgen2 compiler can only precompile the shared framework for
+# the architectures that have official binaries.
+ifneq ($(BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS),y)
+ASPNETCORE_RUNTIME_SRC_DOTNET_OPTS += -p:CrossgenOutput=false
+endif
+
+# The Directory.Build.* files generated by the first project are used by
+# all the other ones.
+define ASPNETCORE_RUNTIME_SRC_BUILD_CMDS
+	$(ASPNETCORE_RUNTIME_SRC_DOTNET_BUILD) \
+		eng/tools/GenerateFiles/GenerateFiles.csproj \
+		$(ASPNETCORE_RUNTIME_SRC_DOTNET_OPTS) -t:Restore
+	$(ASPNETCORE_RUNTIME_SRC_DOTNET_BUILD) \
+		eng/tools/GenerateFiles/GenerateFiles.csproj \
+		$(ASPNETCORE_RUNTIME_SRC_DOTNET_OPTS) -t:GenerateDirectoryBuildFiles
+	$(ASPNETCORE_RUNTIME_SRC_DOTNET_BUILD) \
+		src/Framework/App.Runtime/src/Microsoft.AspNetCore.App.Runtime.sfxproj \
+		$(ASPNETCORE_RUNTIME_SRC_DOTNET_OPTS)
+endef
+
+define ASPNETCORE_RUNTIME_SRC_INSTALL_TARGET_CMDS
+	mkdir -p $(TARGET_DIR)/usr/share/dotnet/shared
+	cp -a $(@D)/artifacts/obj/SharedFx.Layout/Release/$(DOTNET_RID)/shared/Microsoft.AspNetCore.App \
+		$(TARGET_DIR)/usr/share/dotnet/shared/
+endef
+
+$(eval $(generic-package))
diff --git a/package/dotnet/aspnetcore-runtime/Config.in b/package/dotnet/aspnetcore-runtime/Config.in
index 7df4050621..f4d06ea99c 100644
--- a/package/dotnet/aspnetcore-runtime/Config.in
+++ b/package/dotnet/aspnetcore-runtime/Config.in
@@ -1,7 +1,6 @@
 config BR2_PACKAGE_ASPNETCORE_RUNTIME
 	bool "aspnetcore-runtime"
 	depends on BR2_PACKAGE_DOTNET_RUNTIME
-	depends on BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS # pre-built
 	help
 	  The ASP.NET Core runtime (the Microsoft.AspNetCore.App shared
 	  framework), needed to execute ASP.NET Core applications.
@@ -13,11 +12,32 @@ config BR2_PACKAGE_ASPNETCORE_RUNTIME
 
 if BR2_PACKAGE_ASPNETCORE_RUNTIME
 
-# The pre-built runtime provided by Microsoft is the only provider
+choice
+	prompt "aspnetcore-runtime variant"
+	help
+	  Select the ASP.NET Core runtime provider.
+
 config BR2_PACKAGE_ASPNETCORE_RUNTIME_BIN
-	bool
-	default y
+	bool "pre-built"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS
 	select BR2_PACKAGE_HAS_ASPNETCORE_RUNTIME
+	help
+	  Install the pre-built ASP.NET Core runtime provided by
+	  Microsoft.
+
+config BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC
+	bool "built from source"
+	depends on BR2_HOSTARCH = "x86_64" # crossgen2 NuGet package
+	select BR2_PACKAGE_HAS_ASPNETCORE_RUNTIME
+	help
+	  Build the ASP.NET Core runtime from source, with the pre-built
+	  .NET SDK provided by Microsoft.
+
+	  The libraries that come from the dotnet/runtime repository
+	  (Microsoft.Extensions.* and System.*) are taken from the
+	  pre-built NuGet packages.
+
+endchoice
 
 config BR2_PACKAGE_HAS_ASPNETCORE_RUNTIME
 	bool
@@ -25,5 +45,6 @@ config BR2_PACKAGE_HAS_ASPNETCORE_RUNTIME
 config BR2_PACKAGE_PROVIDES_ASPNETCORE_RUNTIME
 	string
 	default "aspnetcore-runtime-bin" if BR2_PACKAGE_ASPNETCORE_RUNTIME_BIN
+	default "aspnetcore-runtime-src" if BR2_PACKAGE_ASPNETCORE_RUNTIME_SRC
 
 endif
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
